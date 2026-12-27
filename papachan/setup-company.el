;;; setup-company.el --- Company completion -*- lexical-binding: nil; -*-
;;; Commentary:
;;; Company is enabled per mode with hooks (clojure, cider-repl, elisp...).

;;; Code:

(use-package company
  :ensure t
  :defer t
  :custom
  (company-idle-delay 0.2) ; popup after 0.2s
  (company-minimum-prefix-length 2) ; after 2 chars
  (company-tooltip-limit 12)
  (company-tooltip-align-annotations t) ; annotations to the right
  (company-selection-wrap-around t)
  (company-show-quick-access t) ; M-1..M-0 to pick a candidate
  (company-require-match nil) ; typing a non-matching char is allowed
  (company-dabbrev-downcase nil)
  (company-dabbrev-ignore-case t)
  :bind
  (:map company-active-map
        ("C-n" . company-select-next)
        ("C-p" . company-select-previous)
        ("<tab>" . company-complete-common-or-cycle)
        ("TAB" . company-complete-common-or-cycle)
        ("<backtab>" . company-select-previous)
        ("C-s" . company-filter-candidates)))

(provide 'setup-company)
;;; setup-company.el ends here