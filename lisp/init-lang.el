;;; -*- lexical-binding: t -*-
(require-init 'treesit)
(require-init 'lang-cc)
(require-init 'lang-lisp)
(require-init 'lang-javascript)
(require-init 'lang-web)
(require-init 'lang-shell)
(require-init 'lang-org)
(require-init 'lang-markdown)
(require-init 'lang-json)
(require-init 'lang-yaml)

(use-package prog-mode
  :ensure nil
  :hook (prog-mode . prettify-symbols-mode))

(use-package text-mode
  :ensure nil
  :custom (text-mode-ispell-word-completion nil)
  :config
  (add-to-list 'auto-mode-alist '("/\\.gitignore\\'" . text-mode))
  (add-to-list 'auto-mode-alist '("/INSTALL\\'" . text-mode))
  (add-to-list 'auto-mode-alist '("/LICENSE\\'" . text-mode)))

(use-package syntax
  :ensure nil
  :config
  (setq syntax-wholeline-max 1000))

(provide 'init-lang)
