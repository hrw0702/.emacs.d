;; -*- coding: utf-8; lexical-binding: t; -*-

(use-package company
  :ensure t
  :init
  (global-company-mode t)
  :config
  (setq company-minimum-prefix-length 2)
  (setq company-idle-delay 0.03)
  ;;  (setq company-show-numbers t)
  (setq company-selection-wrap-around t)
  (setq company-tooltip-align-anotations t)
;  (company-global-modes '(not erc-mode message-mode help-mode gud-mode eshell-mode shell-mode))
  (define-key company-active-map (kbd "M-/") #'company-complete)
  (add-to-list 'company-backends '(company-keywords
                                   company-files
                                   company-abbrev
                                   company-yasnippet
                                   company-dabbrev
                                   company-capf
                                   company-gtags
                                   company-etags)))

(add-hook 'after-init-hook 'global-company-mode)
(add-hook 'shell-mode-hook (lambda () (company-mode 0)))
(add-hook 'eshell-mode-hook (lambda () (company-mode 0)))
(provide 'init-company)
