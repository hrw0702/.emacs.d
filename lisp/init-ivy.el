;; -*- coding: utf-8; lexical-binding: t; -*-

 ;; (use-package company-box
 ;;   :ensure t
 ;;   :if window-system
 ;;   :hook (company-mode . company-box-mode))

 (add-hook 'emacs-lisp-hook
           (lambda()
             (setq (make-local-variable 'company-backends)
                   '(company-elisp
                     company-yasnippet
                     company-abbrev
                     company-dabbrev))))

 (use-package counsel
   :ensure t)

 (use-package ivy
   :ensure t
   :init
   (ivy-mode 1)
   (counsel-mode 1)
   :config
   (setq ivy-use-virtual-buffers t)
   (setq search-default-mode #'char-fold-to-regexp)
   (setq ivy-count-format "(%d/%d) ")
   :bind
   (("C-s" . 'swiper)
    ("C-x b" . 'ivy-switch-buffer)
    ("C-c v" . 'ivy-push-view)
    ("C-c s" . 'ivy-switch-view)
    ("C-c V" . 'ivy-pop-view)
    ("C-x C-@" . 'counsel-mark-ring); 在某些终端上 C-x C-SPC 会被映射为 C-x C-@，比如在 macOS 上，所以要手动设置
    ("C-x C-SPC" . 'counsel-mark-ring)
    :map minibuffer-local-map
    ("C-r" . counsel-minibuffer-history)))

                     ;  (setq lsp-diagnostics-flycheck-enabled nil))

 ;; (use-package lsp-ivy
 ;;   :ensure t
 ;;   :after (lsp-mode)
 ;;   :commands lsp-ivy-workspace-symbol)

(provide 'init-ivy)
;;; init-ivy.el ends here
