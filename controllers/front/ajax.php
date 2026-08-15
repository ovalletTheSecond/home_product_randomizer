<?php
/**
 * AJAX endpoint — returns a freshly-picked random product HTML fragment.
 * Called by the "Trouver un autre produit" button in the widget template.
 * URL: /module/home_product_randomizer/ajax
 */

if (!defined('_PS_VERSION_')) {
    exit;
}

class Home_Product_RandomizerAjaxModuleFrontController extends ModuleFrontController
{
    /** No full-page layout, we only return an HTML fragment */
    public $ajax = true;

    public function initContent()
    {
        header('Content-Type: text/html; charset=utf-8');

        $action = Tools::getValue('action', 'random');
        $product = null;

        if ($action === 'byId') {
            $id = (int) Tools::getValue('id');
            $product = $this->module->getProductById($id);
        } else {
            $exclude = Tools::getValue('exclude', '');
            $excludeIds = [];
            if (is_string($exclude) && $exclude !== '') {
                $excludeIds = array_filter(array_map('intval', explode(',', $exclude)));
            }
            $product = $this->module->getRandomProduct($excludeIds);
        }

        if (!$product) {
            echo '<p class="text-error font-label-bold">Aucun produit disponible.</p>';
            exit;
        }

        $this->context->smarty->assign([
            'hrp_product'  => $product,
            'hrp_ajax_url' => $this->context->link->getModuleLink($this->module->name, 'ajax'),
        ]);

        echo $this->context->smarty->fetch(
            'module:home_product_randomizer/views/templates/hook/random_product.tpl'
        );
        exit;
    }
}
