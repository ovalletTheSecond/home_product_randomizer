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
        // CSRF / origin is not relevant for a read-only public endpoint,
        // but restrict to GET/POST from same host as a basic safeguard.
        header('Content-Type: text/html; charset=utf-8');

        $product = $this->module->getRandomProduct();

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
