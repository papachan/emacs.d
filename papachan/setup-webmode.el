;;; setup-webmode.el --- Summary. -*- lexical-binding: nil; -*-
;;; Commentary:
;;; Code:

;; This keeps minified JS or JSON files with very long lines from freezing Emacs.
(global-so-long-mode 1)

(use-package css-mode
  :mode (("\\.css\\'"   . css-mode)
         ("\\.scss\\'"  . css-mode)))

(defun web-mode-flycheck-plain-html ()
  "Enable Flycheck (html-tidy) in web-mode, but only for plain .html files.
Tidy doesn't understand template syntax (PHP, ERB, Twig...)."
  (when (and buffer-file-name
             (string-match-p "\\.html?\\'" buffer-file-name))
    (flycheck-mode 1)))

(use-package web-mode
  :ensure t
  :defer t
  :bind ("C-c C-;" . web-mode-comment-or-uncomment)
  :mode (("\\.html?\\'" . web-mode)
         ("\\.phtml\\'" . web-mode)
         ("\\.tpl\\'"   . web-mode)
         ("\\.jsp\\'"   . web-mode)
         ("\\.gsp\\'"   . web-mode)
         ("\\.gs\\'"    . web-mode)
         ("\\.twig\\'"  . web-mode)
         ("\\.eex\\'"   . web-mode)
         ("\\.ejs\\'"   . web-mode)
         ("/\\(views\\|html\\|templates\\)/.*\\.php\\'" . web-mode))
  :hook (web-mode . web-mode-flycheck-plain-html)
  :config
  (with-eval-after-load 'flycheck
    (flycheck-add-mode 'html-tidy 'web-mode))
  (setq js-indent-level 2
        web-mode-enable-current-element-highlight t
        web-mode-markup-indent-offset 2
        web-mode-css-indent-offset 2
        web-mode-code-indent-offset 2
        web-mode-extra-snippets
        '(("erb" . (("toto" . ("<% toto | %>\n\n<% end %>"))))
          ("php" . (("dowhile" . ("<?php do { ?>\n\n<?php } while (|); ?>"))
                    ("debug" . ("<?php error_log(__LINE__); ?>")))))))

(use-package javascript
  :defer t
  :commands javascript-mode
  :mode (("\\.jsx\\'" . javascript-mode)
         ("\\.mjs\\'" . javascript-mode)
         ("\\.json\\'" . javascript-mode))
  :init
  :config
  (setq js-indent-level 2
        typescript-ts-mode-indent-offset 2
        json-ts-mode-indent-offset 2))

(use-package typescript-mode
  :mode (("\\.ts\\'" . typescript-mode)
         ("\\.tsx\\'" . typescript-mode))
  :config
  (setq typescript-indent-level 2))

(provide 'setup-webmode)
;;; setup-webmode.el ends here