{**
 * HampterShop — Random Product Widget
 * Rendered both by the hook (full page load) and the AJAX controller (shuffle).
 * Variables:  hrp_product  (array)  hrp_ajax_url  (string)
 *}

<div id="random-product-widget"
     class="random-product-widget flex flex-col md:flex-row gap-gutter items-stretch"
     style="margin-left: 25px;"
     >

  {* ── Product image ── *}
  <div class="random-product__image flex-shrink-0 w-full md:w-[280px] overflow-hidden ">
    {if $hrp_product.image_url}
      <a href="{$hrp_product.url|escape:'html'}" class="random-product__image-link block w-full h-full">
        <img
          src="{$hrp_product.image_url|escape:'html'}"
          alt="{$hrp_product.name|escape:'html'}"
          class="w-full h-full object-cover"
          style="max-height:340px;"
        >
      </a>
    {else}
      <a href="{$hrp_product.url|escape:'html'}" class="random-product__image-link block w-full h-full">
        <div class="w-full h-[220px] bg-surface-high flex items-center justify-center text-4xl">🐹</div>
      </a>
    {/if}
  </div>

  {* ── Product details ── *}
  <div class="random-product__info flex flex-col justify-between gap-md p-lg flex-1">

    <div>
      {* <p class="font-label-bold text-xs uppercase tracking-widest text-secondary mb-xs indie-flower-regular">
        Produit mystère du moment
      </p> *}
      <h2 class="font-display-meme text-headline-md uppercase text-primary leading-none">
        <a href="{$hrp_product.url|escape:'html'}" class="random-product__title-link">{$hrp_product.name|escape:'html'}</a>
      </h2>

      {if $hrp_product.description_short}
        <div class="font-body-md text-on-background mb-md prose max-w-none">
          {$hrp_product.description_short nofilter}
        </div>
      {/if}

      <p class="font-display-meme text-headline-sm text-secondary-container mt-sm">
        {$hrp_product.price|escape:'html'}
      </p>
    </div>

    <div class="flex flex-wrap gap-sm mt-md">
      <a href="{$hrp_product.url|escape:'html'}"
         class="btn-rough px-md py-sm font-label-bold uppercase no-underline bg-primary text-on-primary hover-shiver inline-block">
        Voir le produit →
      </a>
      <button
        type="button"
        id="btn-random-product"
        class="btn-rough px-md py-sm font-label-bold uppercase noshiver"
        data-ajax-url="{$hrp_ajax_url|escape:'html'}"
        onclick="hampterLoadRandomProduct(this)">
        🎲 Trouver un autre produit au hasard
      </button>
    </div>

  </div>
</div>


<style>
  .random-product__image {
    display: flex !important;
    align-items: center !important;
    justify-content: center !important;
    min-height: 280px;
  }

  .random-product__image-link {
    display: block;
    width: 100%;
    height: 100%;
  }

  .random-product__image-link img {
    display: block;
    width: 100%;
    height: auto;
    max-height: 340px;
  }

  .random-product__title-link {
    color: inherit;
    text-decoration: none;
    display: inline-block;
  }

  .random-product__title-link:hover {
    text-decoration: underline;
  }
</style>

<script>
window.hampterLoadRandomProduct = function (btn) {
  var ajaxUrl = btn && btn.dataset.ajaxUrl;
  if (!ajaxUrl) return;
  btn.disabled = true;
  btn.textContent = '⏳ En cours...';

  fetch(ajaxUrl, { credentials: 'same-origin' })
    .then(function (r) { return r.text(); })
    .then(function (html) {
      var widget = document.getElementById('random-product-widget');
      if (!widget) return;
      var tmp = document.createElement('div');
      tmp.innerHTML = html;
      var newWidget = tmp.querySelector('#random-product-widget') || tmp.firstElementChild;
      if (newWidget) widget.replaceWith(newWidget);
    })
    .catch(function () {
      btn.disabled = false;
      btn.textContent = '🎲 Trouver un autre produit au hasard';
    });
};
</script>
