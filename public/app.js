(() => {
  'use strict';

  const PLACEHOLDER_IMAGE =
    'data:image/svg+xml;charset=UTF-8,' +
    encodeURIComponent(
      `<svg xmlns="http://www.w3.org/2000/svg" width="600" height="450" viewBox="0 0 600 450">
        <rect width="600" height="450" fill="#f1f5f9"/>
        <g fill="none" stroke="#94a3b8" stroke-width="4" stroke-linecap="round" stroke-linejoin="round">
          <rect x="230" y="155" width="140" height="105" rx="10"/>
          <circle cx="270" cy="192" r="10"/>
          <path d="M236 248l42-38 28 24 26-22 32 36"/>
        </g>
        <text x="300" y="295" text-anchor="middle" fill="#64748b" font-family="system-ui, sans-serif" font-size="18" font-weight="500">No Image Available</text>
      </svg>`
    );

  // Initialize Supabase client (publishable key only, no auth required)
  const config = window.APP_CONFIG || {};
  if (!config.supabaseUrl || !config.supabaseKey || !window.supabase) {
    console.error('Missing Supabase client configuration.');
  }
  const db = window.supabase.createClient(config.supabaseUrl, config.supabaseKey);

  // State
  let allProducts = [];
  let filteredProducts = [];
  let activeDetailsProduct = null;
  let pendingDeleteProduct = null;

  // DOM References
  const el = {
    productCount: document.getElementById('productCount'),
    searchInput: document.getElementById('searchInput'),
    categoryFilter: document.getElementById('categoryFilter'),
    clearFiltersBtn: document.getElementById('clearFiltersBtn'),
    addProductBtn: document.getElementById('addProductBtn'),

    loadingState: document.getElementById('loadingState'),
    errorState: document.getElementById('errorState'),
    errorMessage: document.getElementById('errorMessage'),
    retryBtn: document.getElementById('retryBtn'),
    emptyState: document.getElementById('emptyState'),
    emptyTitle: document.getElementById('emptyTitle'),
    emptyDescription: document.getElementById('emptyDescription'),
    emptyResetBtn: document.getElementById('emptyResetBtn'),
    productGrid: document.getElementById('productGrid'),

    detailsModal: document.getElementById('detailsModal'),
    detailsCategory: document.getElementById('detailsCategory'),
    detailsTitle: document.getElementById('detailsTitle'),
    detailsMeta: document.getElementById('detailsMeta'),
    galleryMainImage: document.getElementById('galleryMainImage'),
    galleryThumbs: document.getElementById('galleryThumbs'),
    detailsKeywordsSection: document.getElementById('detailsKeywordsSection'),
    detailsKeywordsCount: document.getElementById('detailsKeywordsCount'),
    detailsKeywordsList: document.getElementById('detailsKeywordsList'),
    detailsTableBody: document.getElementById('detailsTableBody'),
    detailsEditBtn: document.getElementById('detailsEditBtn'),
    detailsDeleteBtn: document.getElementById('detailsDeleteBtn'),

    productFormModal: document.getElementById('productFormModal'),
    formModalTitle: document.getElementById('formModalTitle'),
    productForm: document.getElementById('productForm'),
    formProductId: document.getElementById('formProductId'),
    formProductName: document.getElementById('formProductName'),
    formProductCategory: document.getElementById('formProductCategory'),
    categorySuggestions: document.getElementById('categorySuggestions'),
    addImageRowBtn: document.getElementById('addImageRowBtn'),
    imageRowsContainer: document.getElementById('imageRowsContainer'),
    addKeywordRowBtn: document.getElementById('addKeywordRowBtn'),
    keywordRowsContainer: document.getElementById('keywordRowsContainer'),
    addDetailRowBtn: document.getElementById('addDetailRowBtn'),
    detailRowsContainer: document.getElementById('detailRowsContainer'),
    formError: document.getElementById('formError'),
    saveProductBtn: document.getElementById('saveProductBtn'),

    deleteModal: document.getElementById('deleteModal'),
    deleteProductName: document.getElementById('deleteProductName'),
    deleteError: document.getElementById('deleteError'),
    confirmDeleteBtn: document.getElementById('confirmDeleteBtn'),

    toastContainer: document.getElementById('toastContainer'),
  };

  // Helpers
  function showToast(message, type = 'info') {
    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    toast.textContent = message;
    el.toastContainer.appendChild(toast);
    setTimeout(() => toast.remove(), 3600);
  }

  function openModal(modalEl) {
    modalEl.hidden = false;
    document.body.style.overflow = 'hidden';
  }

  function closeModal(modalEl) {
    modalEl.hidden = true;
    const anyOpen = Array.from(document.querySelectorAll('.modal-backdrop')).some((m) => !m.hidden);
    if (!anyOpen) {
      document.body.style.overflow = '';
    }
  }

  function setImageWithFallback(imgEl, url, altText) {
    imgEl.alt = altText || 'Product image';
    imgEl.onerror = () => {
      imgEl.onerror = null;
      imgEl.src = PLACEHOLDER_IMAGE;
    };
    imgEl.src = url && url.trim() ? url.trim() : PLACEHOLDER_IMAGE;
  }

  function isValidUrl(value) {
    try {
      const parsed = new URL(value);
      return parsed.protocol === 'http:' || parsed.protocol === 'https:';
    } catch {
      return false;
    }
  }

  function getSortedImages(product, primaryFirst = true) {
    const imgs = Array.isArray(product.product_images) ? [...product.product_images] : [];
    return imgs.sort((a, b) => {
      if (primaryFirst) {
        const pDiff = Number(Boolean(b.is_primary)) - Number(Boolean(a.is_primary));
        if (pDiff !== 0) return pDiff;
      }
      const orderDiff = (a.sort_order ?? 0) - (b.sort_order ?? 0);
      if (orderDiff !== 0) return orderDiff;
      return String(a.id).localeCompare(String(b.id));
    });
  }

  function getSortedKeywords(product) {
    const keywords = Array.isArray(product.product_keywords) ? [...product.product_keywords] : [];
    return keywords.sort((a, b) => {
      const orderDiff = (a.sort_order ?? 0) - (b.sort_order ?? 0);
      if (orderDiff !== 0) return orderDiff;
      return String(a.id).localeCompare(String(b.id));
    });
  }

  function getSortedDetails(product) {
    const details = Array.isArray(product.product_details) ? [...product.product_details] : [];
    return details.sort((a, b) => {
      const orderDiff = (a.sort_order ?? 0) - (b.sort_order ?? 0);
      if (orderDiff !== 0) return orderDiff;
      return String(a.id).localeCompare(String(b.id));
    });
  }

  function getPrimaryImageUrl(product) {
    const images = getSortedImages(product, true);
    return images[0] ? images[0].image_url : '';
  }

  function formatKeywordType(type) {
    if (type === 'primary') return 'Primary';
    if (type === 'new') return 'New';
    return 'Keyword';
  }

  // Data Loading (4-table schema)
  async function loadProducts() {
    el.loadingState.hidden = false;
    el.errorState.hidden = true;
    el.emptyState.hidden = true;
    el.productGrid.hidden = true;

    try {
      const { data, error } = await db
        .from('products')
        .select(
          `
          id,
          name,
          category,
          import_ref,
          display_order,
          created_at,
          updated_at,
          product_images ( id, image_url, alt_text, is_primary, sort_order ),
          product_keywords ( id, keyword, keyword_type, sort_order ),
          product_details ( id, detail_key, detail_value, sort_order )
        `
        )
        .order('display_order', { ascending: true, nullsFirst: false })
        .order('created_at', { ascending: true })
        .order('name', { ascending: true });

      if (error) throw error;

      allProducts = Array.isArray(data) ? data : [];
      populateCategories();
      applyFilters();
    } catch (err) {
      console.error('Failed to load products:', err);
      el.loadingState.hidden = true;
      el.errorMessage.textContent = err?.message || 'Unable to load products from Supabase.';
      el.errorState.hidden = false;
      el.productCount.textContent = 'Error loading catalogue';
    }
  }

  function populateCategories() {
    const previousValue = el.categoryFilter.value;
    const categories = Array.from(
      new Set(allProducts.map((p) => (p.category || '').trim()).filter(Boolean))
    ).sort((a, b) => a.localeCompare(b));

    el.categoryFilter.innerHTML = '<option value="">All Categories</option>';
    el.categorySuggestions.innerHTML = '';

    categories.forEach((cat) => {
      const option = document.createElement('option');
      option.value = cat;
      option.textContent = cat;
      el.categoryFilter.appendChild(option);

      const suggest = document.createElement('option');
      suggest.value = cat;
      el.categorySuggestions.appendChild(suggest);
    });

    if (categories.includes(previousValue)) {
      el.categoryFilter.value = previousValue;
    }
  }

  function applyFilters() {
    const query = el.searchInput.value.trim().toLowerCase();
    const category = el.categoryFilter.value.trim();

    filteredProducts = allProducts.filter((product) => {
      if (category && (product.category || '').trim() !== category) {
        return false;
      }
      if (!query) return true;

      if ((product.name || '').toLowerCase().includes(query)) return true;
      if ((product.category || '').toLowerCase().includes(query)) return true;

      const keywordMatch = (product.product_keywords || []).some((k) =>
        (k.keyword || '').toLowerCase().includes(query)
      );
      if (keywordMatch) return true;

      return (product.product_details || []).some(
        (d) =>
          (d.detail_key || '').toLowerCase().includes(query) ||
          (d.detail_value || '').toLowerCase().includes(query)
      );
    });

    const hasFilters = Boolean(query || category);
    el.clearFiltersBtn.hidden = !hasFilters;

    const total = allProducts.length;
    const shown = filteredProducts.length;
    el.productCount.textContent = hasFilters
      ? `Showing ${shown} of ${total} ${total === 1 ? 'product' : 'products'}`
      : `${total} ${total === 1 ? 'product' : 'products'}`;

    el.loadingState.hidden = true;
    renderProducts();
  }

  function renderProducts() {
    if (!el.loadingState.hidden || !el.errorState.hidden) return;

    el.productGrid.innerHTML = '';

    if (filteredProducts.length === 0) {
      const hasFilters = Boolean(el.searchInput.value.trim() || el.categoryFilter.value.trim());
      el.productGrid.hidden = true;
      el.emptyState.hidden = false;
      if (allProducts.length === 0) {
        el.emptyTitle.textContent = 'No products in the catalogue yet';
        el.emptyDescription.textContent =
          'Click "Add New Product" to add an item, or execute database/seed-products.sql in your Supabase SQL Editor.';
        el.emptyResetBtn.hidden = true;
      } else {
        el.emptyTitle.textContent = 'No matching products found';
        el.emptyDescription.textContent = hasFilters
          ? 'Try adjusting your search keywords or clearing the category filter.'
          : 'No products available to display.';
        el.emptyResetBtn.hidden = !hasFilters;
      }
      return;
    }

    el.emptyState.hidden = true;
    el.productGrid.hidden = false;

    const fragment = document.createDocumentFragment();

    filteredProducts.forEach((product) => {
      const card = document.createElement('article');
      card.className = 'product-card';
      card.addEventListener('click', () => openDetailsModal(product));

      // Image wrapper
      const imgWrap = document.createElement('div');
      imgWrap.className = 'card-image-wrap';

      const images = getSortedImages(product, true);
      const img = document.createElement('img');
      img.className = 'card-image';
      img.loading = 'lazy';
      setImageWithFallback(
        img,
        getPrimaryImageUrl(product),
        images[0]?.alt_text || product.name
      );
      imgWrap.appendChild(img);

      if (images.length > 1) {
        const countBadge = document.createElement('span');
        countBadge.className = 'card-img-count';
        countBadge.textContent = `${images.length} images`;
        imgWrap.appendChild(countBadge);
      }

      // Body
      const body = document.createElement('div');
      body.className = 'card-body';

      const catBadge = document.createElement('span');
      catBadge.className = 'category-badge';
      catBadge.textContent = product.category || 'Uncategorized';

      const title = document.createElement('h3');
      title.className = 'card-title';
      title.textContent = product.name || 'Unnamed Product';

      body.appendChild(catBadge);
      body.appendChild(title);

      // Direct Actions (View / Edit / Delete)
      const actions = document.createElement('div');
      actions.className = 'card-actions';

      const viewBtn = document.createElement('button');
      viewBtn.type = 'button';
      viewBtn.className = 'btn btn-secondary btn-sm btn-view';
      viewBtn.textContent = 'View Details';
      viewBtn.addEventListener('click', (e) => {
        e.stopPropagation();
        openDetailsModal(product);
      });

      const editBtn = document.createElement('button');
      editBtn.type = 'button';
      editBtn.className = 'btn btn-outline btn-sm';
      editBtn.textContent = 'Edit';
      editBtn.addEventListener('click', (e) => {
        e.stopPropagation();
        openProductFormModal(product);
      });

      const deleteBtn = document.createElement('button');
      deleteBtn.type = 'button';
      deleteBtn.className = 'btn btn-danger-outline btn-sm';
      deleteBtn.textContent = 'Delete';
      deleteBtn.addEventListener('click', (e) => {
        e.stopPropagation();
        openDeleteModal(product);
      });

      actions.appendChild(viewBtn);
      actions.appendChild(editBtn);
      actions.appendChild(deleteBtn);

      card.appendChild(imgWrap);
      card.appendChild(body);
      card.appendChild(actions);
      fragment.appendChild(card);
    });

    el.productGrid.appendChild(fragment);
  }

  // Product Details Modal
  function openDetailsModal(product) {
    activeDetailsProduct = product;
    el.detailsCategory.textContent = product.category || 'Uncategorized';
    el.detailsTitle.textContent = product.name || 'Unnamed Product';

    const images = getSortedImages(product, true);
    const keywords = getSortedKeywords(product);
    const details = getSortedDetails(product);

    // Gallery (primary image always first)
    const initialImage = images[0] || null;
    setImageWithFallback(
      el.galleryMainImage,
      initialImage ? initialImage.image_url : '',
      initialImage?.alt_text || product.name
    );

    el.galleryThumbs.innerHTML = '';
    if (images.length > 0) {
      el.galleryThumbs.hidden = false;
      images.forEach((image, index) => {
        const thumbBtn = document.createElement('button');
        thumbBtn.type = 'button';
        thumbBtn.className = 'thumb-btn' + (index === 0 ? ' active' : '');
        thumbBtn.title = image.is_primary ? 'Primary image' : `View image ${index + 1}`;
        thumbBtn.setAttribute('aria-label', thumbBtn.title);

        const thumbImg = document.createElement('img');
        setImageWithFallback(
          thumbImg,
          image.image_url,
          image.alt_text || `${product.name} thumbnail ${index + 1}`
        );
        thumbBtn.appendChild(thumbImg);

        thumbBtn.addEventListener('click', () => {
          setImageWithFallback(
            el.galleryMainImage,
            image.image_url,
            image.alt_text || `${product.name} image ${index + 1}`
          );
          el.galleryThumbs.querySelectorAll('.thumb-btn').forEach((b) => b.classList.remove('active'));
          thumbBtn.classList.add('active');
        });

        el.galleryThumbs.appendChild(thumbBtn);
      });
    } else {
      el.galleryThumbs.hidden = true;
    }

    // Single Keywords Section
    el.detailsKeywordsList.innerHTML = '';
    if (keywords.length > 0) {
      el.detailsKeywordsSection.hidden = false;
      el.detailsKeywordsCount.textContent = `${keywords.length} ${keywords.length === 1 ? 'keyword' : 'keywords'}`;
      keywords.forEach((kw) => {
        const type = ['primary', 'new', 'keyword'].includes(kw.keyword_type)
          ? kw.keyword_type
          : 'keyword';
        const tag = document.createElement('span');
        tag.className = `keyword-tag keyword-tag-${type}`;

        const textSpan = document.createElement('span');
        textSpan.textContent = kw.keyword;

        const typeBadge = document.createElement('span');
        typeBadge.className = 'keyword-type-dot';
        typeBadge.textContent = formatKeywordType(type);

        tag.appendChild(textSpan);
        tag.appendChild(typeBadge);
        el.detailsKeywordsList.appendChild(tag);
      });
    } else {
      el.detailsKeywordsSection.hidden = false;
      el.detailsKeywordsCount.textContent = '0 keywords';
      const emptyNote = document.createElement('span');
      emptyNote.className = 'muted-text';
      emptyNote.textContent = 'No keywords added for this product.';
      el.detailsKeywordsList.appendChild(emptyNote);
    }

    // Product Details Table (non-keyword specifications only)
    el.detailsMeta.textContent = `${details.length} ${details.length === 1 ? 'specification' : 'specifications'}`;
    el.detailsTableBody.innerHTML = '';
    const appendDetailRow = (key, value) => {
      const tr = document.createElement('tr');
      const tdKey = document.createElement('td');
      tdKey.textContent = key;
      const tdVal = document.createElement('td');
      tdVal.textContent = value;
      tr.appendChild(tdKey);
      tr.appendChild(tdVal);
      el.detailsTableBody.appendChild(tr);
    };

    appendDetailRow('Category', product.category || 'Uncategorized');
    details.forEach((d) => {
      appendDetailRow(d.detail_key || 'Detail', d.detail_value || '');
    });

    openModal(el.detailsModal);
  }

  // SECTION A: Images UI helpers
  function syncImageRowsUI() {
    const rows = Array.from(el.imageRowsContainer.querySelectorAll('.image-row-card'));
    rows.forEach((row, idx) => {
      const idxBadge = row.querySelector('.row-index');
      if (idxBadge) idxBadge.textContent = String(idx + 1);

      const upBtn = row.querySelector('.move-up-btn');
      const downBtn = row.querySelector('.move-down-btn');
      if (upBtn) upBtn.disabled = idx === 0;
      if (downBtn) downBtn.disabled = idx === rows.length - 1;

      const radio = row.querySelector('.primary-radio');
      const label = row.querySelector('.primary-toggle');
      if (radio && label) {
        label.classList.toggle('is-primary', radio.checked);
      }
    });

    // Guarantee one primary radio is checked if rows exist
    if (rows.length > 0 && !rows.some((r) => r.querySelector('.primary-radio')?.checked)) {
      const firstRadio = rows[0].querySelector('.primary-radio');
      if (firstRadio) {
        firstRadio.checked = true;
        rows[0].querySelector('.primary-toggle')?.classList.add('is-primary');
      }
    }
  }

  function addImageRow(imageUrl = '', altText = '', isPrimary = false) {
    const row = document.createElement('div');
    row.className = 'image-row-card';

    const idxBadge = document.createElement('span');
    idxBadge.className = 'row-index';

    const fields = document.createElement('div');
    fields.className = 'image-row-fields';

    const urlInput = document.createElement('input');
    urlInput.type = 'url';
    urlInput.className = 'input image-url-input';
    urlInput.placeholder = 'https://example.com/product-image.png';
    urlInput.value = imageUrl;

    const altInput = document.createElement('input');
    altInput.type = 'text';
    altInput.className = 'input image-alt-input';
    altInput.placeholder = 'Alt text (optional)';
    altInput.value = altText;

    fields.appendChild(urlInput);
    fields.appendChild(altInput);

    const controls = document.createElement('div');
    controls.className = 'image-row-controls';

    const primaryLabel = document.createElement('label');
    primaryLabel.className = 'primary-toggle';
    primaryLabel.title = 'Set as primary image';

    const primaryRadio = document.createElement('input');
    primaryRadio.type = 'radio';
    primaryRadio.name = 'primaryImageChoice';
    primaryRadio.className = 'primary-radio';
    primaryRadio.checked = isPrimary;
    primaryRadio.addEventListener('change', syncImageRowsUI);

    const primaryText = document.createElement('span');
    primaryText.textContent = 'Primary';
    primaryLabel.appendChild(primaryRadio);
    primaryLabel.appendChild(primaryText);

    const upBtn = document.createElement('button');
    upBtn.type = 'button';
    upBtn.className = 'order-btn move-up-btn';
    upBtn.title = 'Move up';
    upBtn.setAttribute('aria-label', 'Move image up');
    upBtn.innerHTML = '&#8593;';
    upBtn.addEventListener('click', () => {
      const prev = row.previousElementSibling;
      if (prev) {
        el.imageRowsContainer.insertBefore(row, prev);
        syncImageRowsUI();
      }
    });

    const downBtn = document.createElement('button');
    downBtn.type = 'button';
    downBtn.className = 'order-btn move-down-btn';
    downBtn.title = 'Move down';
    downBtn.setAttribute('aria-label', 'Move image down');
    downBtn.innerHTML = '&#8595;';
    downBtn.addEventListener('click', () => {
      const next = row.nextElementSibling;
      if (next) {
        el.imageRowsContainer.insertBefore(next, row);
        syncImageRowsUI();
      }
    });

    const removeBtn = document.createElement('button');
    removeBtn.type = 'button';
    removeBtn.className = 'remove-row-btn';
    removeBtn.title = 'Remove image';
    removeBtn.setAttribute('aria-label', 'Remove image');
    removeBtn.innerHTML = '&times;';
    removeBtn.addEventListener('click', () => {
      row.remove();
      syncImageRowsUI();
    });

    controls.appendChild(primaryLabel);
    controls.appendChild(upBtn);
    controls.appendChild(downBtn);
    controls.appendChild(removeBtn);

    row.appendChild(idxBadge);
    row.appendChild(fields);
    row.appendChild(controls);
    el.imageRowsContainer.appendChild(row);
    syncImageRowsUI();
  }

  // SECTION B: Keywords UI helpers
  function addKeywordRow(keyword = '', keywordType = 'primary') {
    const row = document.createElement('div');
    row.className = 'keyword-row';

    const kwInput = document.createElement('input');
    kwInput.type = 'text';
    kwInput.className = 'input keyword-text-input';
    kwInput.placeholder = 'e.g. Hotel Dental Kit';
    kwInput.value = keyword;

    const typeSelect = document.createElement('select');
    typeSelect.className = 'select keyword-type-select';
    [
      { value: 'primary', label: 'Primary' },
      { value: 'new', label: 'New' },
      { value: 'keyword', label: 'Keyword' },
    ].forEach((opt) => {
      const option = document.createElement('option');
      option.value = opt.value;
      option.textContent = opt.label;
      if (opt.value === keywordType) option.selected = true;
      typeSelect.appendChild(option);
    });

    const removeBtn = document.createElement('button');
    removeBtn.type = 'button';
    removeBtn.className = 'remove-row-btn';
    removeBtn.title = 'Remove keyword';
    removeBtn.setAttribute('aria-label', 'Remove keyword');
    removeBtn.innerHTML = '&times;';
    removeBtn.addEventListener('click', () => row.remove());

    row.appendChild(kwInput);
    row.appendChild(typeSelect);
    row.appendChild(removeBtn);
    el.keywordRowsContainer.appendChild(row);
  }

  // SECTION C: Product Details UI helpers
  function addDetailRow(key = '', value = '') {
    const row = document.createElement('div');
    row.className = 'detail-row';

    const keyInput = document.createElement('input');
    keyInput.type = 'text';
    keyInput.className = 'input detail-key-input';
    keyInput.placeholder = 'Key (e.g. Minimum Order Quantity)';
    keyInput.value = key;

    const valueInput = document.createElement('input');
    valueInput.type = 'text';
    valueInput.className = 'input detail-value-input';
    valueInput.placeholder = 'Value (e.g. 1000 Pieces)';
    valueInput.value = value;

    const removeBtn = document.createElement('button');
    removeBtn.type = 'button';
    removeBtn.className = 'remove-row-btn';
    removeBtn.title = 'Remove detail';
    removeBtn.setAttribute('aria-label', 'Remove detail');
    removeBtn.innerHTML = '&times;';
    removeBtn.addEventListener('click', () => row.remove());

    row.appendChild(keyInput);
    row.appendChild(valueInput);
    row.appendChild(removeBtn);
    el.detailRowsContainer.appendChild(row);
  }

  // Add / Edit Modal
  function openProductFormModal(product = null) {
    el.formError.hidden = true;
    el.formError.textContent = '';
    el.imageRowsContainer.innerHTML = '';
    el.keywordRowsContainer.innerHTML = '';
    el.detailRowsContainer.innerHTML = '';

    if (product) {
      el.formModalTitle.textContent = 'Edit Product';
      el.saveProductBtn.textContent = 'Save Changes';
      el.formProductId.value = product.id;
      el.formProductName.value = product.name || '';
      el.formProductCategory.value = product.category || '';

      const images = getSortedImages(product, false);
      if (images.length > 0) {
        images.forEach((img) => addImageRow(img.image_url, img.alt_text || '', Boolean(img.is_primary)));
      } else {
        addImageRow('', '', true);
      }

      const keywords = getSortedKeywords(product);
      if (keywords.length > 0) {
        keywords.forEach((kw) => addKeywordRow(kw.keyword, kw.keyword_type || 'keyword'));
      } else {
        addKeywordRow('', 'primary');
      }

      const details = getSortedDetails(product);
      if (details.length > 0) {
        details.forEach((d) => addDetailRow(d.detail_key, d.detail_value));
      } else {
        addDetailRow('', '');
      }
    } else {
      el.formModalTitle.textContent = 'Add New Product';
      el.saveProductBtn.textContent = 'Add Product';
      el.formProductId.value = '';
      el.formProductName.value = '';
      el.formProductCategory.value = '';
      addImageRow('', '', true);
      addKeywordRow('', 'primary');
      addDetailRow('', '');
    }

    openModal(el.productFormModal);
    setTimeout(() => el.formProductName.focus(), 40);
  }

  function showFormError(message) {
    el.formError.textContent = message;
    el.formError.hidden = false;
  }

  async function handleSaveProduct(event) {
    event.preventDefault();
    el.formError.hidden = true;

    const productId = el.formProductId.value.trim();
    const name = el.formProductName.value.trim();
    const category = el.formProductCategory.value.trim();

    if (!name) {
      showFormError('Product Name is required.');
      el.formProductName.focus();
      return;
    }
    if (!category) {
      showFormError('Category is required.');
      el.formProductCategory.focus();
      return;
    }

    // Collect & validate images (deduplicate URLs while preserving order and primary selection)
    const imageRowEls = Array.from(el.imageRowsContainer.querySelectorAll('.image-row-card'));
    const seenUrls = new Set();
    const images = [];
    for (const row of imageRowEls) {
      const urlInput = row.querySelector('.image-url-input');
      const altInput = row.querySelector('.image-alt-input');
      const isPrimary = Boolean(row.querySelector('.primary-radio')?.checked);
      const url = urlInput.value.trim();
      if (!url) continue;

      if (!isValidUrl(url)) {
        showFormError(`Invalid image URL: "${url}". Please use http:// or https://.`);
        urlInput.focus();
        return;
      }
      if (!seenUrls.has(url)) {
        seenUrls.add(url);
        images.push({
          image_url: url,
          alt_text: altInput.value.trim() || name,
          is_primary: isPrimary,
        });
      }
    }
    if (images.length > 0 && !images.some((i) => i.is_primary)) {
      images[0].is_primary = true;
    }

    // Collect keywords (for product_keywords ONLY)
    const keywordRowEls = Array.from(el.keywordRowsContainer.querySelectorAll('.keyword-row'));
    const keywords = [];
    for (const row of keywordRowEls) {
      const text = row.querySelector('.keyword-text-input').value.trim();
      const type = row.querySelector('.keyword-type-select').value;
      if (!text) continue;
      keywords.push({
        keyword: text,
        keyword_type: ['primary', 'new', 'keyword'].includes(type) ? type : 'keyword',
      });
    }

    // Collect product details (non-keyword specifications ONLY)
    const detailRowEls = Array.from(el.detailRowsContainer.querySelectorAll('.detail-row'));
    const details = [];
    for (const row of detailRowEls) {
      const keyInput = row.querySelector('.detail-key-input');
      const valInput = row.querySelector('.detail-value-input');
      const key = keyInput.value.trim();
      const value = valInput.value.trim();
      if (!key && !value) continue;
      if (!key || !value) {
        showFormError('Each Product Detail row must have both a Key and a Value.');
        (!key ? keyInput : valInput).focus();
        return;
      }
      details.push({ detail_key: key, detail_value: value });
    }

    el.saveProductBtn.disabled = true;
    const originalLabel = el.saveProductBtn.textContent;
    el.saveProductBtn.textContent = 'Saving...';

    try {
      let savedId = productId;

      if (productId) {
        const { error } = await db
          .from('products')
          .update({ name, category, updated_at: new Date().toISOString() })
          .eq('id', productId);
        if (error) throw error;

        const [delImg, delKw, delDet] = await Promise.all([
          db.from('product_images').delete().eq('product_id', productId),
          db.from('product_keywords').delete().eq('product_id', productId),
          db.from('product_details').delete().eq('product_id', productId),
        ]);
        if (delImg.error) throw delImg.error;
        if (delKw.error) throw delKw.error;
        if (delDet.error) throw delDet.error;
      } else {
        const maxOrder = allProducts.reduce(
          (max, p) => (typeof p.display_order === 'number' && p.display_order > max ? p.display_order : max),
          0
        );
        const { data, error } = await db
          .from('products')
          .insert([{ name, category, display_order: maxOrder + 1 }])
          .select('id')
          .single();
        if (error) throw error;
        savedId = data.id;
      }

      if (images.length > 0) {
        const { error } = await db.from('product_images').insert(
          images.map((img, idx) => ({
            product_id: savedId,
            image_url: img.image_url,
            alt_text: img.alt_text,
            is_primary: img.is_primary,
            sort_order: idx,
          }))
        );
        if (error) throw error;
      }

      if (keywords.length > 0) {
        const { error } = await db.from('product_keywords').insert(
          keywords.map((kw, idx) => ({
            product_id: savedId,
            keyword: kw.keyword,
            keyword_type: kw.keyword_type,
            sort_order: idx,
          }))
        );
        if (error) throw error;
      }

      if (details.length > 0) {
        const { error } = await db.from('product_details').insert(
          details.map((d, idx) => ({
            product_id: savedId,
            detail_key: d.detail_key,
            detail_value: d.detail_value,
            sort_order: idx,
          }))
        );
        if (error) throw error;
      }

      closeModal(el.productFormModal);
      if (!el.detailsModal.hidden) {
        closeModal(el.detailsModal);
      }

      showToast(productId ? 'Product updated successfully.' : 'Product added successfully.', 'success');
      await loadProducts();
    } catch (err) {
      console.error('Failed to save product:', err);
      showFormError(err?.message || 'Unable to save product. Please try again.');
    } finally {
      el.saveProductBtn.disabled = false;
      el.saveProductBtn.textContent = originalLabel;
    }
  }

  // Delete Confirmation Modal
  function openDeleteModal(product) {
    pendingDeleteProduct = product;
    el.deleteProductName.textContent = product.name || 'this product';
    el.deleteError.hidden = true;
    el.deleteError.textContent = '';
    openModal(el.deleteModal);
  }

  async function handleConfirmDelete() {
    if (!pendingDeleteProduct) return;

    el.confirmDeleteBtn.disabled = true;
    el.confirmDeleteBtn.textContent = 'Deleting...';
    el.deleteError.hidden = true;

    try {
      const { error } = await db.from('products').delete().eq('id', pendingDeleteProduct.id);
      if (error) throw error;

      const deletedName = pendingDeleteProduct.name;
      pendingDeleteProduct = null;
      closeModal(el.deleteModal);
      if (!el.detailsModal.hidden) {
        closeModal(el.detailsModal);
      }

      showToast(`Deleted "${deletedName}".`, 'success');
      await loadProducts();
    } catch (err) {
      console.error('Delete failed:', err);
      el.deleteError.textContent = err?.message || 'Unable to delete product.';
      el.deleteError.hidden = false;
    } finally {
      el.confirmDeleteBtn.disabled = false;
      el.confirmDeleteBtn.textContent = 'Delete Product';
    }
  }

  // Event Listeners
  el.searchInput.addEventListener('input', applyFilters);
  el.categoryFilter.addEventListener('change', applyFilters);
  el.clearFiltersBtn.addEventListener('click', () => {
    el.searchInput.value = '';
    el.categoryFilter.value = '';
    applyFilters();
  });
  el.emptyResetBtn.addEventListener('click', () => {
    el.searchInput.value = '';
    el.categoryFilter.value = '';
    applyFilters();
  });
  el.retryBtn.addEventListener('click', loadProducts);

  el.addProductBtn.addEventListener('click', () => openProductFormModal(null));
  el.detailsEditBtn.addEventListener('click', () => {
    if (activeDetailsProduct) openProductFormModal(activeDetailsProduct);
  });
  el.detailsDeleteBtn.addEventListener('click', () => {
    if (activeDetailsProduct) openDeleteModal(activeDetailsProduct);
  });

  el.addImageRowBtn.addEventListener('click', () => addImageRow('', '', false));
  el.addKeywordRowBtn.addEventListener('click', () => addKeywordRow('', 'new'));
  el.addDetailRowBtn.addEventListener('click', () => addDetailRow('', ''));
  el.productForm.addEventListener('submit', handleSaveProduct);
  el.confirmDeleteBtn.addEventListener('click', handleConfirmDelete);

  document.querySelectorAll('[data-close-modal]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const target = document.getElementById(btn.dataset.closeModal);
      if (target) closeModal(target);
    });
  });

  document.querySelectorAll('.modal-backdrop').forEach((backdrop) => {
    backdrop.addEventListener('click', (e) => {
      if (e.target === backdrop) closeModal(backdrop);
    });
  });

  document.addEventListener('keydown', (e) => {
    if (e.key !== 'Escape') return;
    const openModals = Array.from(document.querySelectorAll('.modal-backdrop')).filter((m) => !m.hidden);
    if (openModals.length > 0) {
      closeModal(openModals[openModals.length - 1]);
    }
  });

  // Boot
  loadProducts();
})();
