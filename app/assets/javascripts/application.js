
// = require rails-ujs
// = require turbolinks
// = require jquery
// = require_tree .

// Small helper: clicking anywhere on .email-item will load the email via AJAX
$(document).on('turbolinks:load', function() {
  $(document).off('click', '.email-item');
  $(document).on('click', '.email-item', function(e) {
    if ($(e.target).closest('a, button, .btn').length) return;
    var url = $(this).data('url');
    if (url) {
      fetch(url, {
        headers: { Accept: 'text/javascript' },
        credentials: 'same-origin'
      })
        .then(function(response) {
          if (!response.ok) throw new Error('Network response was not ok');
          return response.text();
        })
        .then(function(js) {
          window.eval(js);
        })
        .catch(function(error) {
          console.error('Email load failed:', error);
        });
    }
  });
});
