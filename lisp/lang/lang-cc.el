;;; -*- lexical-binding: t -*-

(require 'simpc-mode)

(defvar my-clangd--query-driver
  (let ((gcc (or (executable-find "gcc") ""))
        (g++ (or (executable-find "g++") "")))
    (string-join (seq-filter (lambda (s) (not (string-empty-p s))) (list gcc g++)) ",")))

(defun my-clangd-args (_interactive)
  (let* ((proj (project-current))
         (cmd-dir (when proj (expand-file-name (project-root proj))))
         (args `("clangd"
                 "--clang-tidy"
                 "--limit-results=15"
                 "--header-insertion=never"
                 "--background-index"
                 "--pch-storage=memory"
                 ,(concat "--query-driver=" my-clangd--query-driver))))
    (when cmd-dir
      (setq args (append args (list (concat "--compile-commands-dir=" cmd-dir)))))
    args))

;; 文件关联：所有 C/C++ 文件走 simpc-mode
(add-to-list 'auto-mode-alist '("\\.c\\'" . simpc-mode))
(add-to-list 'auto-mode-alist '("\\.h\\'" . simpc-mode))
(add-to-list 'auto-mode-alist '("\\.cpp\\'" . simpc-mode))
(add-to-list 'auto-mode-alist '("\\.hpp\\'" . simpc-mode))
(add-to-list 'auto-mode-alist '("\\.cppm\\'" . simpc-mode))
(add-to-list 'auto-mode-alist '("\\.ixx\\'" . simpc-mode))

;; simpc-mode 启动时强制确认缩进为 8
(defun my-simpc-mode-hook ()
  (setq-local simpc-indent-width 8)   ;; 这个变量控制 simpc 缩进步长
  (setq-local tab-width 8)
  (setq-local indent-tabs-mode nil))

(add-hook 'simpc-mode-hook #'my-simpc-mode-hook)

;; Eglot：clangd 给 simpc-mode 用
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs '(simpc-mode . my-clangd-args)))

;; 键位：回车自动缩进
(with-eval-after-load 'simpc-mode
  (define-key simpc-mode-map (kbd "RET") 'newline-and-indent))

(provide 'lang-cc)
