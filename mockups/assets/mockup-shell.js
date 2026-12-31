(function () {
  // Apply frameless bare mode when rendered by headless capture script
  if (new URLSearchParams(window.location.search).get('bare') === '1') {
    document.documentElement.classList.add('bare');
  }

  document.addEventListener('DOMContentLoaded', () => {
    // Interactive dot-matrix bars (non-destructive hover/click exploration)
    document.querySelectorAll('.dot-chart').forEach(chart => {
      const caption = chart.closest('.dot-chart-section')?.querySelector('.dot-caption');
      const cols = chart.querySelectorAll('.dot-col');
      cols.forEach((col, idx) => {
        col.addEventListener('click', () => {
          cols.forEach((c, i) => {
            if (i < cols.length - 1) c.classList.toggle('selected', i === idx);
          });
          if (caption && col.dataset.caption) {
            caption.textContent = col.dataset.caption;
          }
        });
      });
    });

    // Interactive inbox row toggle
    const inboxItems = document.querySelectorAll('.inbox-item[data-interactive="true"]');
    if (inboxItems.length > 0) {
      const countEl = document.querySelector('.inbox-footer-count');
      const updateCount = () => {
        if (!countEl) return;
        const selected = document.querySelectorAll('.inbox-item.selected').length;
        countEl.textContent = `${selected} selected for Brief`;
      };
      inboxItems.forEach(item => {
        item.addEventListener('click', () => {
          item.classList.toggle('selected');
          updateCount();
        });
      });
    }

    // Interactive delta checkboxes
    const deltaBoxes = document.querySelectorAll('.delta-checkbox[data-commit="true"]');
    if (deltaBoxes.length > 0) {
      const commitBtn = document.querySelector('[data-commit-btn]');
      const updateCommit = () => {
        if (!commitBtn) return;
        const checked = document.querySelectorAll('.delta-checkbox[data-commit="true"]:checked').length;
        commitBtn.textContent = `Commit ${checked} Change${checked === 1 ? '' : 's'}`;
      };
      deltaBoxes.forEach(box => box.addEventListener('change', updateCommit));
    }
  });
})();
