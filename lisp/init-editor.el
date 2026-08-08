;;; -*- lexical-binding: t -*-

;;; 智能扩大选区
(use-package expand-region
  :ensure t
  :bind ("M-RET" . er/expand-region))
(provide 'init-keymap)

;;; 选择单行
(defun select-current-line ()
  "Select the current line."
  (interactive)
  (end-of-line)
  (set-mark (line-beginning-position)))

(global-set-key (kbd "M-l") 'select-current-line)

;;; 格式化代码，代码相对应格式化工具要下载
(use-package apheleia
  :ensure t
  :bind ("<f1>" . apheleia-format-buffer)
  :hook (apheleia-inhibit-functions . my-apheleia-inhibit-p)
  :custom (apheleia-log-only-errors t)
  :config
  (add-to-list 'apheleia-mode-alist '(sh-mode . shfmt))
  (add-to-list 'apheleia-mode-alist '(simpc-mode . clang-format))
  (add-to-list 'apheleia-mode-alist '(cuda-mode . clang-format))
  (add-to-list 'apheleia-mode-alist '(protobuf-mode . clang-format))

  (dolist (formatter '(prettier prettier-css prettier-html prettier-javascript
                                prettier-json prettier-scss prettier-svelte
                                prettier-typescript prettier-yaml))
    (setf (alist-get formatter apheleia-formatters)
          '("prettier" "--stdin-filepath"
            (or (apheleia-formatters-local-buffer-file-name)
                (apheleia-formatters-mode-extension)
                ".js")))))

(provide 'init-editor)
