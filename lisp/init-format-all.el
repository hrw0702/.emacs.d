;; -*- coding: utf-8; lexical-binding: t; -*-
;; 格式化
(use-package format-all
  :ensure t
  :defer t
  :hook (prog-mode . format-all-mode)
  :bind ("C-c f" . #'format-all-region-or-buffer))
(provide 'init-format-all)
