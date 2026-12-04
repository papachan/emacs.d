;;; shortcuts.el --- Shortcuts.  -*- lexical-binding: nil; -*-
;;; Commentary:

;;; Code:
(require 'toggle-quotes)

(use-package expand-region
  :ensure t
  ;; only er/expand-region and er/contract-region are autoloaded; er/mark-word
  ;; lives in er-basic-expansions and needs an explicit autoload.
  :commands (er/expand-region er/mark-word))

(use-package change-inner :ensure t)

(global-set-key (kbd "C-x C-b") 'ibuffer)
(global-set-key (kbd "C-c =") 'er/expand-region)
(global-set-key (kbd "C-c h") 'kill-buffer-file-name-or-default-directory)
(global-set-key (kbd "M-n") 'er/mark-word)
(global-set-key (kbd "M-i") 'change-inner)
(global-set-key (kbd "M-o") 'change-outer)
;; trim all blank space left between two sexp or two words
(global-set-key (kbd "C-c <deletechar>") 'fixup-whitespace)
(global-set-key (kbd "C-c w") 'select-whole-line)
(global-set-key (kbd "C-x k") 'kill-current-buffer)
;; toggle between the current and the previous buffer; press again to go back
(global-set-key (kbd "C-c b") 'mode-line-other-buffer)
;; (global-set-key (kbd "C-c C-o") 'delete-trailing-whitespace)
(global-set-key (kbd "C-c o") 'insert-a-blank-line)
(global-set-key (kbd "C-x C-c") 'quit-emacs)
(global-set-key (kbd "C-x 3") 'split-window-right-and-move-there-dammit)
;; new *scratch* buffer keybing conflict with org-mode
(global-set-key (kbd "C-x 4 n") 'create-scratch-buffer)
(global-set-key (kbd "C-x 5 n") 'make-frame-command)
;; select the previous window across all frames
(global-set-key (kbd "C-x 5 O") 'previous-multiframe-window)
;; this alias is redundant since Emacs 24.4 electric-indent-mode is on by default and already does this.
;; (global-set-key (kbd "RET") 'newline-and-indent)
;; new line alias
(global-set-key (kbd "C-c y") "\C-a\C- \C-n\M-w\C-y")
(global-set-key (kbd "C-c C-y") 'copy-region-from-left-window-to-point)
(global-set-key (kbd "C-c -") 'buffer/clear)
;; Dired
(global-set-key (kbd "C-x c d") 'current-directory)
(global-set-key (kbd "C-c i") 'copy-symbol-at-point)
(global-set-key (kbd "C-c I") 'my-string-at-point)
(global-set-key (kbd "C-x j") 'json-pretty-print-buffer)
(global-set-key (kbd "C-c a") 'increment-number-at-point)
(global-set-key (kbd "C-c x") 'my-decrement-number-at-point)
(global-set-key (kbd "C-c f") 'reopen-last-closed-file)
(global-set-key (kbd "C-x p E") 'clojure-open-project-deps-edn)
;; delete N chars forward, prompting for N when no prefix arg is given;
;; You can add N as a prefix as this: c-u 8 C-c z
(global-set-key (kbd "C-c z") 'delete-chars-forward)
(global-set-key (kbd "C-'") 'toggle-quotes)
(global-set-key (kbd "C-x g") 'simple-toggle-highlight-symbol-at-point)
(global-set-key (kbd "M-g h") 'insert-gitconfig-template)

(provide 'shortcuts)
;;; shortcuts.el ends here