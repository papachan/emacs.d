;;; setup-flycheck.el --- On-the-fly syntax checking.  -*- lexical-binding: nil; -*-
;;; Commentary:
;;

;;; Code:

(use-package flycheck
  :ensure t
  :hook
  (lisp-interaction-mode . flycheck-mode)
  (emacs-lisp-mode       . flycheck-mode)
  (json-mode             . flycheck-mode)
  (web-mode              . flycheck-mode)
  (markdown-mode         . flycheck-mode))

(provide 'setup-flycheck)
;;; setup-flycheck.el ends here