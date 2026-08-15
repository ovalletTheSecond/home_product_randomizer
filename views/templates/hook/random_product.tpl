{**
 * HampterShop — Random Product Widget (carousel edition)
 * Variables: hrp_product (array), hrp_ajax_url (string)
 *}

<div id="random-product-widget"
     class="random-product-widget"
     data-product-id="{$hrp_product.id|intval}"
     data-ajax-url="{$hrp_ajax_url|escape:'html'}">

  <button type="button"
          id="hrp-prev"
          class="hrp-nav hrp-nav--prev btn-rough"
          aria-label="Produit précédent">
    <span class="material-symbols-outlined text-headline-md">arrow_back</span>
  </button>

  <div class="random-product-viewport" id="random-product-viewport">
    <div class="random-product-track" id="random-product-track">
      <div class="random-product-slide"
           data-product-id="{$hrp_product.id|intval}"
           id="random-product-card">

        <div class="random-product__image">
          {if $hrp_product.image_url}
            <a href="{$hrp_product.url|escape:'html'}" class="random-product__image-link">
              <img src="{$hrp_product.image_url|escape:'html'}" alt="{$hrp_product.name|escape:'html'}">
            </a>
          {else}
            <a href="{$hrp_product.url|escape:'html'}" class="random-product__image-link">
              <div class="random-product__placeholder">🐹</div>
            </a>
          {/if}
        </div>

        <div class="random-product__info">
          <div>
            <h2 class="font-display-meme text-headline-md uppercase text-primary leading-none">
              <a href="{$hrp_product.url|escape:'html'}" class="random-product__title-link">{$hrp_product.name|escape:'html'}</a>
            </h2>

            {if $hrp_product.description_short}
              <div class="font-body-md text-on-background mb-md prose max-w-none">
                {$hrp_product.description_short nofilter}
              </div>
            {/if}

            <p class="random-product__price font-display-meme text-headline-sm text-secondary-container mt-sm">
              {$hrp_product.price|escape:'html'}
            </p>
          </div>

          <div class="random-product__actions">
            <a href="{$hrp_product.url|escape:'html'}"
               class="btn-rough px-md py-sm font-label-bold uppercase no-underline bg-primary text-on-primary hover-shiver inline-block">
              Voir le produit →
            </a>
          </div>
        </div>

      </div>
    </div>
  </div>

  <button type="button"
          id="hrp-next"
          class="hrp-nav hrp-nav--next btn-rough"
          aria-label="Produit suivant">
    <span class="material-symbols-outlined text-headline-md">arrow_forward</span>
  </button>
</div>

<style>
  .random-product-widget {
    display: flex;
    align-items: stretch;
    justify-content: center;
    gap: 0.75rem;
    position: relative;
    min-height: 360px;
  }

  .random-product-viewport {
    flex: 1 1 auto;
    min-width: 0;
    overflow: hidden;
    position: relative;
    border: 4px solid #1c1c0f;
    background: #fff;
    box-shadow: 6px 6px 0 #003f87;
  }

  .random-product-track {
    display: flex;
    height: 100%;
    will-change: transform;
    transition: transform 0.35s cubic-bezier(0.25, 1, 0.5, 1);
  }

  .random-product-track.is-dragging {
    transition: none;
  }

  .random-product-slide {
    flex: 0 0 100%;
    width: 100%;
    display: flex;
    flex-direction: row;
    gap: 1rem;
    align-items: stretch;
    padding: 1rem;
    box-sizing: border-box;
  }

  .random-product__image {
    flex: 0 0 280px;
    width: 280px;
    min-height: 280px;
    display: flex;
    align-items: center;
    justify-content: center;
    overflow: hidden;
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
    object-fit: contain;
  }

  .random-product__placeholder {
    width: 100%;
    height: 220px;
    background: var(--color-surface-high, #f3f3f3);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 4rem;
  }

  .random-product__info {
    flex: 1 1 auto;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    gap: 1rem;
    padding: 0.5rem;
    min-width: 0;
  }

  .random-product__title-link {
    color: inherit;
    text-decoration: none;
    display: inline-block;
  }

  .random-product__title-link:hover {
    text-decoration: underline;
  }

  .random-product__actions {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin-top: 1rem;
  }

  .hrp-nav {
    flex: 0 0 auto;
    min-width: 48px;
    min-height: 48px;
    align-self: center;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0.5rem;
    z-index: 5;
    transition: opacity 0.2s ease, transform 0.1s ease;
  }

  .hrp-nav:disabled {
    opacity: 0;
    pointer-events: none;
    cursor: not-allowed;
    transform: none !important;
  }

  .hrp-nav--hidden {
    opacity: 0;
    pointer-events: none;
  }

  .hrp-nav:hover:not(:disabled) {
    transform: scale(1.08);
  }

  .hrp-nav:active:not(:disabled) {
    transform: scale(0.95);
  }

  @media (max-width: 767px) {
    .random-product-widget {
      gap: 0.4rem;
      padding: 0 4px;
      min-height: auto;
    }

    .random-product-viewport {
      border-width: 3px;
      box-shadow: 4px 4px 0 #003f87;
    }

    .random-product-slide {
      flex-direction: column;
      align-items: center;
      padding: 0.75rem;
      gap: 0.75rem;
    }

    .random-product__image {
      flex: 0 0 auto;
      width: 100%;
      max-width: 240px;
      min-height: auto;
    }

    .random-product__image-link img {
      max-height: 240px;
    }

    .random-product__info {
      text-align: center;
      align-items: center;
      padding: 0;
    }

    .random-product__info h2 {
      font-size: 1.25rem;
    }

    .random-product__actions {
      justify-content: center;
      margin-top: 0.75rem;
    }

    .hrp-nav {
      min-width: 40px;
      min-height: 40px;
      padding: 0.3rem;
    }

    .hrp-nav .material-symbols-outlined {
      font-size: 1.5rem;
    }

    .hrp-nav:disabled,
    .hrp-nav.is-disabled {
      opacity: 0.35;
      cursor: not-allowed;
    }
  }
</style>

<script>
(function () {
  'use strict';

  if (window.HampterRandomProductInit) return;
  window.HampterRandomProductInit = true;

  var WIDGET, VIEWPORT, TRACK, LEFT, RIGHT, AJAX_URL;
  var history = [];
  var index = -1;
  var cache = {};
  var maxHistory = 10;
  var isAnimating = false;
  var LS_KEY = 'hrp_history_v1';

  var dragStartX = 0;
  var dragCurrentX = 0;
  var isDragging = false;

  function loadHistory() {
    try {
      var raw = window.localStorage.getItem(LS_KEY);
      if (raw) history = JSON.parse(raw);
    } catch (e) {
      history = [];
    }
    if (!Array.isArray(history)) history = [];
  }

  function saveHistory() {
    try {
      window.localStorage.setItem(LS_KEY, JSON.stringify(history.slice(-maxHistory)));
    } catch (e) {}
  }

  function init() {
    WIDGET = document.getElementById('random-product-widget');
    if (!WIDGET) return;

    VIEWPORT = document.getElementById('random-product-viewport');
    TRACK = document.getElementById('random-product-track');
    LEFT = document.getElementById('hrp-prev');
    RIGHT = document.getElementById('hrp-next');
    AJAX_URL = WIDGET.dataset.ajaxUrl;

    var initialId = parseInt(WIDGET.dataset.productId, 10);
    if (!initialId || isNaN(initialId)) return;

    loadHistory();

    var existingIndex = history.indexOf(initialId);
    if (existingIndex === -1) {
      history.push(initialId);
      if (history.length > maxHistory) history.shift();
      saveHistory();
      existingIndex = history.indexOf(initialId);
    }
    index = existingIndex;

    var currentSlide = TRACK.querySelector('.random-product-slide');
    if (currentSlide) cache[initialId] = currentSlide.innerHTML;

    bindEvents();
    updateButtons();
    preload();
  }

  function makeSlideHtml(id, html) {
    return '<div class="random-product-slide" data-product-id="' + id + '">' + html + '</div>';
  }

  function parseCardHtml(html) {
    var tmp = document.createElement('div');
    tmp.innerHTML = html;
    var widget = tmp.querySelector('#random-product-widget');
    var card = tmp.querySelector('#random-product-card') || tmp.querySelector('.random-product-slide');
    if (!widget || !card) return null;
    var id = parseInt(widget.dataset.productId, 10);
    if (!id || isNaN(id)) id = parseInt(card.dataset.productId, 10);
    if (!id || isNaN(id)) return null;
    return { id: id, html: card.innerHTML };
  }

  function bindEvents() {
    LEFT.addEventListener('click', goPrev);
    RIGHT.addEventListener('click', goNext);

    TRACK.addEventListener('touchstart', onDragStart, { passive: true });
    TRACK.addEventListener('touchmove', onDragMove, { passive: true });
    TRACK.addEventListener('touchend', onDragEnd, { passive: true });
    TRACK.addEventListener('touchcancel', onDragEnd, { passive: true });

    TRACK.addEventListener('mousedown', onMouseDown);

    WIDGET.setAttribute('tabindex', '0');
    WIDGET.addEventListener('keydown', function (e) {
      if (e.key === 'ArrowLeft') { e.preventDefault(); goPrev(); }
      else if (e.key === 'ArrowRight') { e.preventDefault(); goNext(); }
    });
  }

  function getViewportWidth() {
    return VIEWPORT.clientWidth;
  }

  function setTrackTransform(offset, transition) {
    if (transition) TRACK.classList.remove('is-dragging');
    else TRACK.classList.add('is-dragging');
    TRACK.style.transform = 'translateX(' + offset + 'px)';
  }

  function onDragStart(e) {
    if (isAnimating) return;
    var point = e.touches ? e.touches[0] : e;
    dragStartX = point.clientX;
    dragCurrentX = dragStartX;
    isDragging = true;
  }

  function onDragMove(e) {
    if (!isDragging) return;
    var point = e.touches ? e.touches[0] : e;
    dragCurrentX = point.clientX;
    setTrackTransform(dragCurrentX - dragStartX, false);
  }

  function onDragEnd(e) {
    if (!isDragging) return;
    isDragging = false;
    var diff = dragCurrentX - dragStartX;
    var threshold = Math.max(50, getViewportWidth() * 0.18);

    if (diff < -threshold) goNext();
    else if (diff > threshold) goPrev();
    else setTrackTransform(0, true);
  }

  function onMouseDown(e) {
    if (isAnimating) return;
    e.preventDefault();
    dragStartX = e.clientX;
    dragCurrentX = dragStartX;
    isDragging = true;

    function onMouseMove(ev) {
      if (!isDragging) return;
      dragCurrentX = ev.clientX;
      setTrackTransform(dragCurrentX - dragStartX, false);
    }

    function onMouseUp() {
      if (!isDragging) return;
      isDragging = false;
      var diff = dragCurrentX - dragStartX;
      var threshold = Math.max(50, getViewportWidth() * 0.18);
      if (diff < -threshold) goNext();
      else if (diff > threshold) goPrev();
      else setTrackTransform(0, true);
      document.removeEventListener('mousemove', onMouseMove);
      document.removeEventListener('mouseup', onMouseUp);
    }

    document.addEventListener('mousemove', onMouseMove);
    document.addEventListener('mouseup', onMouseUp);
  }

  function goPrev() {
    if (isAnimating) {
      setTrackTransform(0, true);
      return;
    }
    if (index <= 0) {
      setTrackTransform(0, true);
      return;
    }
    showProduct(history[index - 1], 'right');
  }

  function goNext() {
    if (isAnimating) {
      setTrackTransform(0, true);
      return;
    }
    if (index < history.length - 1) {
      showProduct(history[index + 1], 'left');
    } else {
      fetchNewProduct();
    }
  }

  function fetchNewProduct() {
    var excludeIds = history.slice();

    if (cache._next && cache._next.id) {
      var next = cache._next;
      delete cache._next;
      history.push(next.id);
      if (history.length > maxHistory) history.shift();
      saveHistory();
      index = history.indexOf(next.id);
      renderTransition(next.id, next.html, 'left');
      return;
    }

    isAnimating = true;
    fetch(AJAX_URL + '?action=random&exclude=' + excludeIds.join(','), { credentials: 'same-origin' })
      .then(function (r) { return r.text(); })
      .then(function (html) {
        isAnimating = false;
        var parsed = parseCardHtml(html);
        if (!parsed) return;
        cache[parsed.id] = parsed.html;
        history.push(parsed.id);
        if (history.length > maxHistory) history.shift();
        saveHistory();
        index = history.indexOf(parsed.id);
        renderTransition(parsed.id, parsed.html, 'left');
      })
      .catch(function () {
        isAnimating = false;
        setTrackTransform(0, true);
      });
  }

  function showProduct(id, direction) {
    if (isAnimating) return;
    if (cache[id]) {
      index = history.indexOf(id);
      renderTransition(id, cache[id], direction);
    } else {
      isAnimating = true;
      fetch(AJAX_URL + '?action=byId&id=' + id, { credentials: 'same-origin' })
        .then(function (r) { return r.text(); })
        .then(function (html) {
          isAnimating = false;
          var parsed = parseCardHtml(html);
          if (!parsed) return;
          cache[parsed.id] = parsed.html;
          index = history.indexOf(parsed.id);
          renderTransition(parsed.id, parsed.html, direction);
        })
        .catch(function () {
          isAnimating = false;
          setTrackTransform(0, true);
        });
    }
  }

  function renderTransition(id, html, direction) {
    if (isAnimating) return;
    isAnimating = true;

    var viewportWidth = getViewportWidth();
    var currentSlide = TRACK.querySelector('.random-product-slide');

    if (!currentSlide) {
      TRACK.innerHTML = makeSlideHtml(id, html);
      isAnimating = false;
      updateButtons();
      preload();
      return;
    }

    var newSlideHtml = makeSlideHtml(id, html);
    var tmp = document.createElement('div');
    tmp.innerHTML = newSlideHtml;
    var newSlide = tmp.firstElementChild;

    if (direction === 'left') {
      newSlide.style.transform = 'translateX(' + viewportWidth + 'px)';
      TRACK.appendChild(newSlide);
      requestAnimationFrame(function () {
        requestAnimationFrame(function () {
          TRACK.style.transform = 'translateX(-' + viewportWidth + 'px)';
        });
      });
    } else {
      newSlide.style.transform = 'translateX(-' + viewportWidth + 'px)';
      TRACK.insertBefore(newSlide, currentSlide);
      requestAnimationFrame(function () {
        requestAnimationFrame(function () {
          TRACK.style.transform = 'translateX(' + viewportWidth + 'px)';
        });
      });
    }

    setTimeout(function () {
      TRACK.innerHTML = '';
      newSlide.style.transform = '';
      TRACK.appendChild(newSlide);
      setTrackTransform(0, true);
      isAnimating = false;
      updateButtons();
      preload();
    }, 350);
  }

  function updateButtons() {
    var atStart = index <= 0;
    if (atStart) {
      LEFT.classList.add('is-disabled');
      LEFT.style.visibility = 'hidden';
      LEFT.style.pointerEvents = 'none';
    } else {
      LEFT.classList.remove('is-disabled');
      LEFT.style.visibility = '';
      LEFT.style.pointerEvents = '';
    }
    RIGHT.classList.remove('is-disabled');
  }

  function preload() {
    if (index > 0) {
      var prevId = history[index - 1];
      if (!cache[prevId]) {
        fetch(AJAX_URL + '?action=byId&id=' + prevId, { credentials: 'same-origin' })
          .then(function (r) { return r.text(); })
          .then(function (html) {
            var parsed = parseCardHtml(html);
            if (parsed) cache[parsed.id] = parsed.html;
          });
      }
    }

    if (index === history.length - 1 && !cache._next) {
      var excludeIds = history.slice();
      fetch(AJAX_URL + '?action=random&exclude=' + excludeIds.join(','), { credentials: 'same-origin' })
        .then(function (r) { return r.text(); })
        .then(function (html) {
          var parsed = parseCardHtml(html);
          if (parsed) cache._next = { id: parsed.id, html: parsed.html };
        });
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();
</script>
