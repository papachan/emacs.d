;;; misc.el --- Summary. -*- lexical-binding: nil; -*-

;;; Commentary:
;;; Code:

(use-package whitespace
  :init
  (dolist (hook '(prog-mode-hook text-mode-hook))
    (add-hook hook #'whitespace-mode))
  :config
  (setq whitespace-line-column 90)
  (setq whitespace-style '(face tabs empty trailing lines-tail tab-mark)))

;; to ensure files have no trailing whitespace
(add-hook 'before-save-hook 'delete-trailing-whitespace)

(setq delete-by-moving-to-trash t)

(prefer-coding-system 'utf-8-unix)

(setq-default buffer-file-coding-system 'utf-8-unix)

(setq ring-bell-function 'ignore)

;; Faster process I/O (LSP, grep, git...)
;; (setq w32-pipe-read-delay 0)
(setq w32-pipe-buffer-size (* 64 1024))
(setq read-process-output-max (* 1024 1024))

;; (setq w32-lwindow-modifier 'super)
(setq w32-pass-lwindow-to-system nil)
(setq-default bidi-paragraph-direction 'left-to-right)
;; faster display of long lines
(setq bidi-inhibit-bpa t)

;; Opening the GUI after a terminal session (emacs -nw) saved the desktop fails
;; with "Wrong type argument: number-or-marker-p, (+ -9)": Emacs adds a small
;; offset (DX DY) to the frame position, which on Windows is the list (+ -9)
;; for a maximized frame. Drop these two optional arguments.
(defun papachan/frameset-drop-tty-offset (args)
  "Remove DX and DY from ARGS of `frameset--restore-frame'."
  (take 4 args))
(advice-add 'frameset--restore-frame :filter-args
            #'papachan/frameset-drop-tty-offset)

(if (fboundp 'desktop-save-mode)
    (desktop-save-mode 1))

(setq-default indent-tabs-mode nil)
(setq-default c-basic-offset 4)

(setq create-lockfiles nil)
(setq make-backup-files nil)

;; require a final newline
(setq require-final-newline t)

(column-number-mode)

(mouse-wheel-mode t)
(blink-cursor-mode -1)

; move-text
(move-text-default-bindings)

(recentf-mode 1)
(setq recentf-max-menu-items 10)
(setq recentf-max-saved-items 10)

;; Always use spaces, not tabs, when indenting
(setq-default indent-tabs-mode nil)
(setq-default c-basic-offset 4)

;; Prevent lock files from creating.
(setq create-lockfiles nil)
(setq make-backup-files nil)

(scroll-bar-mode 1)
(menu-bar-mode -1)
(tool-bar-mode -1)

(setq use-short-answers t)

(show-paren-mode 1)
(setq show-paren-style 'parenthesis)
(electric-indent-mode +1)
(electric-pair-mode 1)
(setq electric-pair-preserve-balance nil)
(window-numbering-mode 1)
; move-text
(move-text-default-bindings)
;; Highlight current line
(global-hl-line-mode 1)

(provide 'misc)
;;; misc.el ends here