;;; -*- lexical-binding: t; -*-
;; Загружаем тему при старте
(load-theme 'gruvbox-dark-medium t)
(setq custom-enabled-themes '(gruvbox-dark-medium))

(electric-pair-mode 1)
(cua-mode 1)                
(menu-bar-mode -1)
;(tool-bar-mode -1)
(global-auto-revert-mode 1)
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative) 
(setq backup-directory-alist '(("." . "~/.emacs_backups")))
(require 'dired-x)
(setq global-auto-revert-non-file-buffers t)
(setq dired-auto-revert-buffer t)

;; C-s — сохранить файл
;; (global-set-key (kbd "C-s") 'save-buffer)

;; C-q — выйти из Emacs
;; (global-set-key (kbd "C-q") 'save-buffers-kill-terminal)

;; Поиск вперёд на M-s
;; (global-set-key (kbd "M-s") 'isearch-forward)

;; (global-set-key (kbd "M-g") 'goto-line)

;; Run compile command
(global-set-key (kbd "C-q") 'compile)

;; Закрыть текущее окно (не фрейм) по C-x C-q
;;(global-set-key (kbd "C-x C-q") 'delete-window)

;; Вариант 2: Открыть директорию текущего файла (удобнее)
(global-set-key (kbd "C-x C-a") 'dired-jump)

(require 'multiple-cursors)

;; Пример раскладки (вы можете выбрать свою)
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<") 'mc/mark-all-like-this)

;; Добавьте это в конфиг, если пользуетесь CUA-mode
(define-key mc/keymap (kbd "C-c")
  (lambda () (interactive) (mc/run-command-for-all-cursors #'cua-copy-region)))
(define-key mc/keymap (kbd "C-x")
  (lambda () (interactive) (mc/run-command-for-all-cursors #'cua-cut-region)))

(use-package lsp-mode
  :ensure t
  :hook ((python-mode . lsp)
         (c-mode      . lsp)
         (c++-mode    . lsp)
         (rust-mode   . lsp)
         (go-mode     . lsp)
         (zig-mode    . lsp))
  :commands lsp
  :config
  ;; Использовать company для подсказок
  (setq lsp-completion-provider :capf)
  ;; Не блокировать Emacs при запуске сервера
  (setq lsp-sync-connect nil))

;; ============================================
;; COMPLETION PREVIEW (только если доступно)
;; ============================================
(when (fboundp 'global-completion-preview-mode)
  (global-completion-preview-mode 1))

;; ============================================
;; CUSTOM-SET-VARIABLES
;; ============================================
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(company eglot go-mode gruvbox-theme lsp-mode lsp-pyright lsp-ui
	     multiple-cursors rust-mode zig-mode)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
(put 'scroll-left 'disabled nil)
