// Vanilla JavaScript tab controller for DaisyUI tabs
// Works without requiring Stimulus registration
(function() {
  'use strict';

  function initTabs() {
    // Find all tablists
    document.querySelectorAll('[role="tablist"][data-controller="daisyui--tab"]').forEach(function(tablist) {
      const tabs = tablist.querySelectorAll('[role="tab"][data-daisyui--tab-target="tab"]');
      
      if (tabs.length === 0) return;

      // Initialize: ensure only active tab has tab-active class
      tabs.forEach(function(tab, index) {
        if (!tab.classList.contains('tab-active')) {
          tab.setAttribute('aria-selected', 'false');
        }
      });

      // Add click handlers to each tab
      tabs.forEach(function(tab) {
        tab.addEventListener('click', function(event) {
          // Don't do anything if tab is disabled
          if (this.hasAttribute('disabled') || this.hasAttribute('aria-disabled')) {
            return;
          }

          // Prevent default navigation for links
          if (this.tagName === 'A') {
            event.preventDefault();
          }

          // Remove active class from all tabs in this tablist
          tabs.forEach(function(t) {
            t.classList.remove('tab-active');
            t.setAttribute('aria-selected', 'false');
          });

          // Add active class to clicked tab
          this.classList.add('tab-active');
          this.setAttribute('aria-selected', 'true');
        });
      });
    });
  }

  // Initialize on DOM ready
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initTabs);
  } else {
    initTabs();
  }

  // Re-initialize when new content is added (for dynamic content)
  if (typeof MutationObserver !== 'undefined') {
    const observer = new MutationObserver(function(mutations) {
      let shouldReinit = false;
      mutations.forEach(function(mutation) {
        if (mutation.addedNodes.length > 0) {
          shouldReinit = true;
        }
      });
      if (shouldReinit) {
        initTabs();
      }
    });

    observer.observe(document.body, {
      childList: true,
      subtree: true
    });
  }
})();

