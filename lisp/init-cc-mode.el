;; -*- lexical-binding: t; -*-

;; hs-minor-mode for folding source code
(add-hook 'c-mode-common-hook 'hs-minor-mode)

;; Available C style:
;; “gnu”: The default style for GNU projects
;; “k&r”: What Kernighan and Ritchie, the authors of C used in their book
;; “bsd”: What BSD developers use, aka “Allman style” after Eric Allman.
;; “whitesmith”: Popularized by the examples that came with Whitesmiths C, an early commercial C compiler.
;; “stroustrup”: What Stroustrup, the author of C++ used in his book
;; “ellemtel”: Popular C++ coding standards as defined by “Programming in C++, Rules and Recommendations,” Erik Nyquist and Mats Henricson, Ellemtel
;; “linux”: What the Linux developers use for kernel development
;; “python”: What Python developers use for extension modules
;; “java”: The default style for java-mode (see below)
;; “user”: When you want to define your own style


(use-package cc-mode
  :config
  (setq c-default-style '((java-mode . "java")
                          (awk-mode . "awk")
                          (other . "linux"))))




 (use-package lsp-mode
   :ensure t
   :init (setq lsp-keymap-prefix "C-c l")
   :hook ((c-mode c++-mode) . lsp)
   :config
   (setq lsp-diagnostics-disabled-modes t))

 (use-package lsp-ui
   :ensure t
   :config
   (setq lsp-ui-doc-position 'top)
   :commands
   lsp-ui-mode)


;; (require 'eglot)
;; (add-to-list 'eglot-server-programs '((c++-mode c-mode) "clangd"))
;; (add-hook 'c-mode-hook 'eglot-ensure)
;; (add-hook 'c++-mode-hook 'eglot-ensure)
;; (add-hook 'c-or-c++mode-hook 'eglot-ensure)
;; (add-to-list 'auto-mode-alist '("\\.h$" . c-mode))
;; (add-to-list 'auto-mode-alist '("\\.c$" . c-mode))
;; (setq c-default-style "stroustrup")
;; (setq c-basic-offset 8)
;; (setq c-basic-indent 8)
;; (c-set-offset 'innamespace 0)
;; (setq-default indent-tabs-mode nil)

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

;; 默认compile命令格式
(setq compile-command "gcc -Wall -o outputfile sourcefile.c")

(provide 'init-cc-mode)
