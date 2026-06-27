<?php
/**
 * HampterShop — Random Product Widget
 *
 * Registers the `displayRandomProduct` hook and renders a randomly-picked
 * active product. An AJAX front-controller lets the JS shuffle button
 * reload the widget without a full page refresh.
 */

if (!defined('_PS_VERSION_')) {
    exit;
}

class Home_Product_Randomizer extends Module
{
    public function __construct()
    {
        $this->name         = 'home_product_randomizer';
        $this->tab          = 'front_office_features';
        $this->version      = '1.0.0';
        $this->author       = 'HampterShop';
        $this->need_instance = 0;
        $this->ps_versions_compliancy = ['min' => '1.7.6.0', 'max' => _PS_VERSION_];
        $this->bootstrap    = true;

        parent::__construct();

        $this->displayName = $this->l('HampterShop Random Product Widget');
        $this->description = $this->l('Affiche un produit aléatoire sur la homepage avec un bouton pour en trouver un autre.');
    }

    /* ══════════════════════════════════════════════════════
       INSTALL / UNINSTALL
    ══════════════════════════════════════════════════════ */

    public function install()
    {
        return parent::install()
            && $this->registerHook('displayRandomProduct');
    }

    public function uninstall()
    {
        return parent::uninstall();
    }

    /* ══════════════════════════════════════════════════════
       HOOKS
    ══════════════════════════════════════════════════════ */

    public function hookDisplayRandomProduct($params)
    {
        $product = $this->getRandomProduct();
        if (!$product) {
            return '';
        }

        $this->context->smarty->assign([
            'hrp_product'  => $product,
            'hrp_ajax_url' => $this->context->link->getModuleLink($this->name, 'ajax'),
        ]);

        return $this->fetch('module:home_product_randomizer/views/templates/hook/random_product.tpl');
    }

    /* ══════════════════════════════════════════════════════
       PRODUCT PICKER (public so the AJAX controller can reuse it)
    ══════════════════════════════════════════════════════ */

    public function getRandomProduct()
    {
        $idShop = (int) $this->context->shop->id;
        $idLang = (int) $this->context->language->id;
        $p      = _DB_PREFIX_;

        $row = Db::getInstance()->getRow("
            SELECT p.id_product, p.price,
                   pl.name, pl.description_short, pl.link_rewrite,
                   MAX(image_shop.id_image) AS id_image
            FROM `{$p}product` p
            INNER JOIN `{$p}product_shop` product_shop
                ON (p.id_product = product_shop.id_product
                    AND product_shop.id_shop = {$idShop}
                    AND product_shop.active = 1)
            LEFT JOIN `{$p}product_lang` pl
                ON (p.id_product = pl.id_product
                    AND pl.id_lang = {$idLang}
                    AND pl.id_shop = {$idShop})
            LEFT JOIN `{$p}image_shop` image_shop
                ON (image_shop.id_product = p.id_product
                    AND image_shop.cover = 1
                    AND image_shop.id_shop = {$idShop})
            GROUP BY p.id_product
            ORDER BY RAND()
        ");

        if (!$row) {
            return null;
        }

        $imageUrl = '';
        if (!empty($row['id_image'])) {
            $imageUrl = $this->context->link->getImageLink(
                $row['link_rewrite'],
                (int) $row['id_image'],
                'large_default'
            );
        }

        $productUrl = $this->context->link->getProductLink(
            (int) $row['id_product'],
            $row['link_rewrite'],
            null,
            null,
            $idLang
        );

        $rawPrice = (float) Product::getPriceStatic((int) $row['id_product']);
        $currency = $this->context->currency;
        $price = $currency
            ? number_format($rawPrice, $currency->decimals, ',', ' ') . ' ' . $currency->sign
            : number_format($rawPrice, 2, ',', ' ') . ' €';

        return [
            'id'                => (int) $row['id_product'],
            'name'              => $row['name'],
            'description_short' => $row['description_short'],
            'url'               => $productUrl,
            'image_url'         => $imageUrl,
            'price'             => $price,
        ];
    }
}
