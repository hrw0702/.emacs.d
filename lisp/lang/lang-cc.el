;;; -*- lexical-binding: t -*-
(defvar my-clangd--query-driver
  (concat (executable-find "gcc") "," (executable-find "g++")))

(defun my-clangd-args (_interactive)
  (let ((proj (project-current)))
    `("clangd"
      "--clang-tidy"
      "--limit-results=15"
      "--header-insertion=never"
      "--background-index"
      "--pch-storage=memory"
      "--experimental-modules-support"
      ,(concat "--query-driver=" my-clangd--query-driver)
      ,(concat "--compile-commands-dir="
               (expand-file-name (if proj (project-root proj) default-directory))))))


(use-package simpc-mode
  :ensure nil
  :mode "\\.\\(c\\|h\\|cpp\\|hpp\\|cppm\\|ixx|\\)\\'"
  :config
  (with-eval-after-load 'eglot
            (add-to-list 'eglot-server-programs '(simpc-mode . my-clangd-args))))

;; 自定义代码缩进格式
(defun my-c-mode-common-hook()
  (setq default-tab-width 8)
  (setq tab-width 8)
  (setq c-basic-offset 8)
  (setq indent-tabs-mode nil)
  (setq c-auto-newline nil)
  (setq-default c-electric-flag t)
  (electric-indent-mode 1)
  (c-toggle-auto-hungry-state 1)
  (define-key c-mode-base-map [(return)] 'newline-and-indent))

(add-hook 'c-mode-common-hook 'my-c-mode-common-hook)

(provide 'lang-cc)
