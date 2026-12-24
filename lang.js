  (function () {
    var tabs = { tr: document.getElementById('panel-tr'), en: document.getElementById('panel-en') };
    var btns = { tr: document.getElementById('btn-tr'), en: document.getElementById('btn-en') };
    function show(lang, updateHash) {
      Object.keys(tabs).forEach(function (k) {
        tabs[k].hidden = (k !== lang);
        btns[k].setAttribute('aria-selected', String(k === lang));
      });
      Array.prototype.forEach.call(document.querySelectorAll('.t-tr'), function (el) { el.hidden = (lang !== 'tr'); });
      Array.prototype.forEach.call(document.querySelectorAll('.t-en'), function (el) { el.hidden = (lang !== 'en'); });
      document.documentElement.lang = lang;
      if (updateHash) { try { history.replaceState(null, '', '#' + lang); } catch (e) {} }
    }
    Object.keys(btns).forEach(function (k) {
      btns[k].addEventListener('click', function () { show(k, true); });
    });
    var initial = (location.hash || '').replace('#', '');
    show(initial === 'en' ? 'en' : 'tr', false);
  })();
