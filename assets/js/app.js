const pageLoader = document.querySelector("[data-page-loader]");
const hidePageLoader = () => {
  if (!pageLoader || pageLoader.classList.contains("is-hidden")) return;
  pageLoader.classList.add("is-hidden");
  window.setTimeout(() => pageLoader.remove(), 500);
};

if (document.readyState === "complete") {
  hidePageLoader();
} else {
  window.addEventListener("load", hidePageLoader, { once: true });
}

document.querySelectorAll("[data-flash]").forEach((flash) => {
  window.setTimeout(() => {
    flash.style.transition = "opacity 250ms ease, transform 250ms ease";
    flash.style.opacity = "0";
    flash.style.transform = "translateY(-8px)";
    window.setTimeout(() => flash.remove(), 260);
  }, 3800);
});

document.querySelectorAll("[data-password-toggle]").forEach((toggle) => {
  const input = document.getElementById(toggle.dataset.passwordToggle);
  const icon = toggle.querySelector(".material-symbols-outlined");
  if (!input) return;
  toggle.addEventListener("click", () => {
    const visible = input.type === "text";
    input.type = visible ? "password" : "text";
    toggle.setAttribute(
      "aria-label",
      visible ? "Show password" : "Hide password",
    );
    if (icon) icon.textContent = visible ? "visibility" : "visibility_off";
  });
});

document.querySelectorAll("[data-quantity-input]").forEach((input) => {
  input.addEventListener("change", () => input.closest("form")?.submit());
});

document.querySelectorAll("[data-quantity-stepper]").forEach((stepper) => {
  const input = stepper.querySelector('input[name="quantity"], input[name^="quantity["]');
  if (!input) return;
  const message = stepper.parentElement?.querySelector("[data-stock-message]") || stepper.querySelector("[data-stock-message]");
  const maximum = () => Number.parseInt(stepper.dataset.stockLimit, 10) || 0;
  const showStockMessage = () => {
    if (!message) return;
    message.textContent = maximum() > 0 ? `Out of stock — only ${maximum()} available.` : "Out of stock.";
    message.classList.remove("hidden");
  };
  const hideStockMessage = () => message?.classList.add("hidden");
  const variantSelect = stepper.closest("form")?.querySelector('select[name="variant_id"]');
  const syncVariantStock = () => {
    const selected = variantSelect?.selectedOptions?.[0];
    if (!selected || selected.dataset.stock === undefined) return;
    stepper.dataset.stockLimit = selected.dataset.stock;
    if ((Number.parseInt(input.value, 10) || 1) > maximum()) {
      input.value = String(Math.max(1, maximum()));
      showStockMessage();
    }
  };
  variantSelect?.addEventListener("change", syncVariantStock);
  syncVariantStock();
  const updateQuantity = (change) => {
    const current = Number.parseInt(input.value, 10) || 1;
    const next = current + change;
    if (change > 0 && (maximum() < 1 || next > maximum())) {
      showStockMessage();
      return;
    }
    input.value = String(Math.max(1, next));
    hideStockMessage();
    if (stepper.closest("[data-cart-quantity-form]")) stepper.closest("form")?.submit();
  };
  stepper.querySelector("[data-quantity-decrease]")?.addEventListener("click", () => updateQuantity(-1));
  stepper.querySelector("[data-quantity-increase]")?.addEventListener("click", () => updateQuantity(1));
  input.addEventListener("change", () => {
    const requested = Number.parseInt(input.value, 10) || 1;
    if (maximum() < 1 || requested > maximum()) {
      input.value = String(Math.max(1, maximum()));
      showStockMessage();
      return;
    }
    input.value = String(Math.max(1, requested));
    hideStockMessage();
    if (stepper.closest("[data-cart-quantity-form]")) stepper.closest("form")?.submit();
  });
});

document.querySelectorAll("[data-description-collapsible]").forEach((description) => {
  const toggle = description.parentElement?.querySelector("[data-description-toggle]");
  if (!toggle) return;
  const updateToggle = () => {
    const isLong = description.scrollHeight > description.clientHeight + 2;
    toggle.classList.toggle("hidden", !isLong && !description.classList.contains("is-expanded"));
  };
  updateToggle();
  toggle.addEventListener("click", () => {
    const expanded = description.classList.toggle("is-expanded");
    description.classList.toggle("is-collapsed", !expanded);
    toggle.textContent = expanded ? "See less" : "See more";
    updateToggle();
  });
});

document.querySelectorAll("[data-rich-editor]").forEach((editor) => {
  const surface = editor.querySelector("[data-rich-editor-surface]");
  const input = editor.querySelector("[data-rich-editor-input]");
  if (!surface || !input) return;
  const sync = () => {
    input.value = surface.innerHTML;
  };
  surface.addEventListener("input", sync);
  surface.closest("form")?.addEventListener("submit", sync);
  editor.querySelectorAll("[data-rich-command]").forEach((button) => {
    button.addEventListener("mousedown", (event) => event.preventDefault());
    button.addEventListener("click", () => {
      surface.focus();
      document.execCommand(
        button.dataset.richCommand,
        false,
        button.dataset.richValue || null,
      );
      sync();
    });
  });
  sync();
});

document.querySelectorAll("[data-menu-toggle]").forEach((toggle) => {
  const menu = document.querySelector(
    toggle.dataset.menuTarget || "[data-menu]",
  );
  if (!menu) return;
  toggle.addEventListener("click", () => {
    const open = menu.classList.toggle("hidden") === false;
    toggle.setAttribute("aria-expanded", String(open));
    const icon = toggle.querySelector(".material-symbols-outlined");
    if (icon) icon.textContent = open ? "close" : "menu";
  });
});

const galleryMain = document.querySelector("#product-gallery-main");
const galleryThumbs = [...document.querySelectorAll("[data-gallery-image]")];
const galleryPrev = document.querySelector("[data-gallery-prev]");
const galleryNext = document.querySelector("[data-gallery-next]");
const galleryOpen = document.querySelector("[data-gallery-open]");
const galleryModal = document.querySelector("[data-gallery-modal]");
const galleryModalImage = document.querySelector("[data-gallery-modal-image]");
const galleryModalPrev = document.querySelector("[data-gallery-modal-prev]");
const galleryModalNext = document.querySelector("[data-gallery-modal-next]");
const galleryModalCounter = document.querySelector("[data-gallery-counter]");
const galleryModalThumbs = document.querySelector("[data-gallery-modal-thumbs]");
const galleryViewerStage = document.querySelector(".product-image-viewer-stage");
let galleryIndex = 0;
let galleryTimer;
let galleryZoom = 1;
let galleryPanX = 0;
let galleryPanY = 0;
let galleryDragging = false;
let galleryDragStartX = 0;
let galleryDragStartY = 0;
let galleryDragOriginX = 0;
let galleryDragOriginY = 0;
const galleryPointers = new Map();
let galleryPinchStartDistance = 0;
let galleryPinchStartZoom = 1;
let galleryPinchStartPanX = 0;
let galleryPinchStartPanY = 0;

const showGalleryImage = (nextIndex) => {
  if (!galleryMain || !galleryThumbs.length) return;
  galleryIndex = (nextIndex + galleryThumbs.length) % galleryThumbs.length;
  const thumbnail = galleryThumbs[galleryIndex];
  galleryMain.src = thumbnail.dataset.galleryImage || galleryMain.src;
  galleryMain.alt = thumbnail.dataset.galleryAlt || galleryMain.alt;
  if (galleryModalImage) {
    galleryModalImage.src = galleryMain.src;
    galleryModalImage.alt = galleryMain.alt;
  }
  if (galleryModalCounter) galleryModalCounter.textContent = `${galleryIndex + 1} / ${galleryThumbs.length}`;
  galleryThumbs.forEach((item, index) => {
    const active = index === galleryIndex;
    item.classList.toggle("border-2", active);
    item.classList.toggle("border-black", active);
    item.classList.toggle("border-zinc-200", !active);
    item.querySelector("img")?.classList.toggle("opacity-70", !active);
  });
};

const setGalleryZoom = (zoom) => {
  galleryZoom = Math.min(3, Math.max(1, zoom));
  if (galleryZoom === 1) {
    galleryPanX = 0;
    galleryPanY = 0;
  }
  if (galleryModalImage) {
    galleryModalImage.style.transform = `translate(${galleryPanX}px, ${galleryPanY}px) scale(${galleryZoom})`;
    galleryModalImage.classList.toggle("is-zoomed", galleryZoom > 1);
  }
  const reset = document.querySelector("[data-gallery-zoom-reset]");
  if (reset) reset.textContent = `${Math.round(galleryZoom * 100)}%`;
};

const updateGalleryPan = () => {
  if (!galleryModalImage) return;
  galleryModalImage.style.transform = `translate(${galleryPanX}px, ${galleryPanY}px) scale(${galleryZoom})`;
};

const zoomGalleryAt = (nextZoom, clientX, clientY) => {
  if (!galleryModalImage || !galleryViewerStage) return;
  const previousZoom = galleryZoom;
  const boundedZoom = Math.min(3, Math.max(1, nextZoom));
  if (boundedZoom === previousZoom) return;
  const stage = galleryViewerStage.getBoundingClientRect();
  const centerX = stage.left + stage.width / 2;
  const centerY = stage.top + stage.height / 2;
  const focusX = clientX - centerX;
  const focusY = clientY - centerY;
  galleryPanX = focusX - ((focusX - galleryPanX) * boundedZoom) / previousZoom;
  galleryPanY = focusY - ((focusY - galleryPanY) * boundedZoom) / previousZoom;
  galleryZoom = boundedZoom;
  updateGalleryPan();
  const reset = document.querySelector("[data-gallery-zoom-reset]");
  if (reset) reset.textContent = `${Math.round(galleryZoom * 100)}%`;
  galleryModalImage.classList.toggle("is-zoomed", galleryZoom > 1);
  if (galleryZoom === 1) {
    galleryPanX = 0;
    galleryPanY = 0;
    updateGalleryPan();
  }
};

const closeGalleryModal = () => {
  if (!galleryModal) return;
  galleryModal.classList.add("hidden");
  galleryModal.classList.remove("flex");
  galleryModal.setAttribute("aria-hidden", "true");
  document.body.classList.remove("overflow-hidden");
  setGalleryZoom(1);
  if (galleryThumbs.length > 1) {
    galleryTimer = window.setInterval(() => showGalleryImage(galleryIndex + 1), 5000);
  }
};

const openGalleryModal = () => {
  if (!galleryModal) return;
  if (galleryTimer) window.clearInterval(galleryTimer);
  showGalleryImage(galleryIndex);
  galleryModal.classList.remove("hidden");
  galleryModal.classList.add("flex");
  galleryModal.setAttribute("aria-hidden", "false");
  document.body.classList.add("overflow-hidden");
  galleryModal.querySelector("[data-gallery-close]")?.focus();
};

galleryThumbs.forEach((thumbnail, index) => {
  thumbnail.addEventListener("click", () => showGalleryImage(index));
});
galleryPrev?.addEventListener("click", () => showGalleryImage(galleryIndex - 1));
galleryNext?.addEventListener("click", () => showGalleryImage(galleryIndex + 1));
galleryOpen?.addEventListener("click", openGalleryModal);
galleryModalPrev?.addEventListener("click", () => showGalleryImage(galleryIndex - 1));
galleryModalNext?.addEventListener("click", () => showGalleryImage(galleryIndex + 1));
document.querySelectorAll("[data-gallery-close]").forEach((button) => button.addEventListener("click", closeGalleryModal));
document.querySelector("[data-gallery-zoom-in]")?.addEventListener("click", () => setGalleryZoom(galleryZoom + 0.25));
document.querySelector("[data-gallery-zoom-out]")?.addEventListener("click", () => setGalleryZoom(galleryZoom - 0.25));
document.querySelector("[data-gallery-zoom-reset]")?.addEventListener("click", () => setGalleryZoom(1));
galleryModalImage?.addEventListener("wheel", (event) => {
  event.preventDefault();
  zoomGalleryAt(galleryZoom + (event.deltaY < 0 ? 0.15 : -0.15), event.clientX, event.clientY);
}, { passive: false });
galleryModalImage?.addEventListener("pointerdown", (event) => {
  galleryPointers.set(event.pointerId, { x: event.clientX, y: event.clientY });
  galleryModalImage.setPointerCapture(event.pointerId);
  if (galleryPointers.size >= 2) {
    const [first, second] = [...galleryPointers.values()];
    galleryPinchStartDistance = Math.hypot(second.x - first.x, second.y - first.y);
    galleryPinchStartZoom = galleryZoom;
    galleryPinchStartPanX = galleryPanX;
    galleryPinchStartPanY = galleryPanY;
    galleryDragging = false;
    galleryModalImage.classList.remove("is-dragging");
    return;
  }
  if (galleryZoom <= 1) return;
  galleryDragging = true;
  galleryDragStartX = event.clientX;
  galleryDragStartY = event.clientY;
  galleryDragOriginX = galleryPanX;
  galleryDragOriginY = galleryPanY;
  galleryModalImage.classList.add("is-dragging");
});
galleryModalImage?.addEventListener("pointermove", (event) => {
  if (galleryPointers.has(event.pointerId)) {
    galleryPointers.set(event.pointerId, { x: event.clientX, y: event.clientY });
  }
  if (galleryPointers.size >= 2) {
    const [first, second] = [...galleryPointers.values()];
    const distance = Math.hypot(second.x - first.x, second.y - first.y);
    const midpointX = (first.x + second.x) / 2;
    const midpointY = (first.y + second.y) / 2;
    if (galleryPinchStartDistance > 0) {
      const nextZoom = Math.min(3, Math.max(1, galleryPinchStartZoom * distance / galleryPinchStartDistance));
      const stage = galleryViewerStage?.getBoundingClientRect();
      if (stage) {
        const focusX = midpointX - (stage.left + stage.width / 2);
        const focusY = midpointY - (stage.top + stage.height / 2);
        galleryZoom = nextZoom;
        galleryPanX = focusX - ((focusX - galleryPinchStartPanX) * nextZoom) / galleryPinchStartZoom;
        galleryPanY = focusY - ((focusY - galleryPinchStartPanY) * nextZoom) / galleryPinchStartZoom;
        updateGalleryPan();
        const reset = document.querySelector("[data-gallery-zoom-reset]");
        if (reset) reset.textContent = `${Math.round(galleryZoom * 100)}%`;
        galleryModalImage.classList.toggle("is-zoomed", galleryZoom > 1);
      }
    }
    return;
  }
  if (!galleryDragging) return;
  galleryPanX = galleryDragOriginX + event.clientX - galleryDragStartX;
  galleryPanY = galleryDragOriginY + event.clientY - galleryDragStartY;
  updateGalleryPan();
});
galleryModalImage?.addEventListener("pointerup", (event) => {
  galleryPointers.delete(event.pointerId);
  galleryDragging = false;
  galleryModalImage.releasePointerCapture?.(event.pointerId);
  galleryModalImage.classList.remove("is-dragging");
});
galleryModalImage?.addEventListener("pointercancel", (event) => {
  galleryPointers.delete(event.pointerId);
  galleryDragging = false;
  galleryModalImage.classList.remove("is-dragging");
});
document.addEventListener("keydown", (event) => {
  if (!galleryModal || galleryModal.classList.contains("hidden")) return;
  if (event.key === "Escape") closeGalleryModal();
  if (event.key === "ArrowLeft") showGalleryImage(galleryIndex - 1);
  if (event.key === "ArrowRight") showGalleryImage(galleryIndex + 1);
});
if (galleryModalThumbs) {
  galleryThumbs.forEach((thumbnail, index) => {
    const button = thumbnail.cloneNode(true);
    button.className = "image-viewer-thumb";
    button.addEventListener("click", () => showGalleryImage(index));
    galleryModalThumbs.appendChild(button);
  });
}
if (galleryThumbs.length > 1) {
  galleryTimer = window.setInterval(() => showGalleryImage(galleryIndex + 1), 5000);
}

const unavailablePaymentModal = document.querySelector(
  "[data-payment-unavailable-modal]",
);
const checkoutForm = document.querySelector("[data-checkout-form]");
const cashOnDelivery = document.querySelector(
  'input[name="payment_method"][value="cod"]',
);
const showUnavailablePayment = () => {
  if (!unavailablePaymentModal) return;
  unavailablePaymentModal.classList.remove("hidden");
  unavailablePaymentModal.classList.add("flex");
  unavailablePaymentModal.setAttribute("aria-hidden", "false");
};
const hideUnavailablePayment = () => {
  if (!unavailablePaymentModal) return;
  unavailablePaymentModal.classList.add("hidden");
  unavailablePaymentModal.classList.remove("flex");
  unavailablePaymentModal.setAttribute("aria-hidden", "true");
};
document.querySelectorAll("[data-unavailable-payment]").forEach((payment) => {
  payment.addEventListener("change", showUnavailablePayment);
});
checkoutForm?.addEventListener("submit", (event) => {
  if (checkoutForm.querySelector("[data-unavailable-payment]:checked")) {
    event.preventDefault();
    showUnavailablePayment();
  }
});
document.querySelectorAll("[data-payment-modal-close]").forEach((button) => {
  button.addEventListener("click", () => {
    if (cashOnDelivery) cashOnDelivery.checked = true;
    hideUnavailablePayment();
  });
});
unavailablePaymentModal?.addEventListener("click", (event) => {
  if (event.target === unavailablePaymentModal) hideUnavailablePayment();
});

document.querySelectorAll("[data-expand-toggle]").forEach((toggle) => {
  const target = document.querySelector(toggle.dataset.expandTarget || "");
  if (!target) return;
  const moreLabel = toggle.dataset.expandMore || "See more";
  const lessLabel = toggle.dataset.expandLess || "See less";
  toggle.addEventListener("click", () => {
    const expanded = target.classList.toggle("is-expanded");
    toggle.setAttribute("aria-expanded", String(expanded));
    toggle.textContent = expanded ? lessLabel : moreLabel;
  });
});

document.querySelectorAll("[data-live-search]").forEach((form) => {
  const input = form.querySelector('input[name="q"]');
  const resultsBox = form.querySelector("[data-live-search-results]");
  const endpoint = form.dataset.searchEndpoint;
  if (!input || !resultsBox || !endpoint) return;

  let timer;
  let controller;
  const hideResults = () => {
    resultsBox.hidden = true;
    resultsBox.replaceChildren();
  };
  const showResults = (results) => {
    resultsBox.replaceChildren();
    if (!results.length) {
      const empty = document.createElement("p");
      empty.className = "px-4 py-3 text-xs text-zinc-500";
      empty.textContent = "No matching frames found.";
      resultsBox.append(empty);
      resultsBox.hidden = false;
      return;
    }
    results.forEach((result) => {
      const link = document.createElement("a");
      link.className = "block border-b border-zinc-100 px-4 py-3 last:border-0 hover:bg-zinc-50";
      link.href = `${form.dataset.searchBase || ""}product?slug=${encodeURIComponent(result.slug)}`;
      const name = document.createElement("strong");
      name.className = "block truncate text-xs text-ink";
      name.textContent = result.name;
      const meta = document.createElement("span");
      meta.className = "mt-1 block truncate text-[11px] text-zinc-500";
      meta.textContent = [result.brand, result.price].filter(Boolean).join(" · ");
      link.append(name, meta);
      resultsBox.append(link);
    });
    resultsBox.hidden = false;
  };

  input.addEventListener("input", () => {
    window.clearTimeout(timer);
    controller?.abort();
    const query = input.value.trim();
    if (query.length < 2) {
      hideResults();
      return;
    }
    timer = window.setTimeout(async () => {
      controller = new AbortController();
      try {
        const response = await fetch(`${endpoint}?q=${encodeURIComponent(query)}`, {
          headers: { Accept: "application/json" },
          signal: controller.signal,
        });
        if (!response.ok) throw new Error("Search request failed");
        showResults((await response.json()).results || []);
      } catch (error) {
        if (error.name !== "AbortError") hideResults();
      }
    }, 180);
  });
  input.addEventListener("focus", () => {
    if (input.value.trim().length >= 2) input.dispatchEvent(new Event("input"));
  });
  document.addEventListener("click", (event) => {
    if (!form.contains(event.target)) hideResults();
  });
});

document.querySelectorAll("[data-address-select]").forEach((select) => {
  const form = select.closest("form");
  const setValue = (name, value) => {
    const field = form?.querySelector(`[name="${name}"]`);
    if (field) field.value = value || "";
  };
  const fillAddress = () => {
    const option = select.selectedOptions[0];
    if (!option || option.value === "0") return;
    const nameParts = (option.dataset.recipient || "").trim().split(/\s+/, 2);
    setValue("first_name", nameParts[0] || "");
    setValue("last_name", nameParts[1] || "");
    setValue("phone", option.dataset.phone);
    setValue("address", [option.dataset.line1, option.dataset.line2].filter(Boolean).join(", "));
    setValue("city", option.dataset.city);
    setValue("state", option.dataset.state);
    setValue("district", option.dataset.district);
    setValue("municipality", option.dataset.municipality);
    setValue("ward_number", option.dataset.ward);
    setValue("tole_locality", option.dataset.tole);
    setValue("street_chowk", option.dataset.street);
    setValue("house_number", option.dataset.house);
    setValue("nearby_landmark", option.dataset.landmark);
    setValue("postal_code", option.dataset.postal);
  };
  select.addEventListener("change", fillAddress);
  if (select.value !== "0") fillAddress();
});

document.querySelectorAll("[data-newsletter-form]").forEach((form) => {
  const button = form.querySelector('button[type="submit"]');
  const csrf = form.querySelector('input[name="csrf"]');

  const showNewsletterToast = (message, success) => {
    const toast = document.createElement("div");
    toast.className = `fixed bottom-5 right-5 z-[100] max-w-sm rounded-xl border px-4 py-3 text-sm shadow-lg ${
      success
        ? "border-green-200 bg-green-50 text-green-700"
        : "border-red-200 bg-red-50 text-red-700"
    }`;
    toast.setAttribute("role", success ? "status" : "alert");
    toast.textContent = message;
    document.body.append(toast);
    window.setTimeout(() => toast.remove(), 4500);
  };

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (button) {
      button.disabled = true;
      button.textContent = "Sending...";
    }

    try {
      const formData = new FormData(form);
      const response = await fetch(form.dataset.newsletterEndpoint, {
        method: "POST",
        body: formData,
        headers: { Accept: "application/json", "X-Requested-With": "XMLHttpRequest" },
      });
      const result = await response.json();
      if (!response.ok) throw new Error(result.message || "Request failed.");

      if (csrf && result.csrf) csrf.value = result.csrf;
      showNewsletterToast(result.message, result.success);
      if (result.success) form.reset();
    } catch (error) {
      showNewsletterToast(error.message || "Something went wrong. Please try again.", false);
    } finally {
      if (button) {
        button.disabled = false;
        button.textContent = "Join";
      }
    }
  });
});
