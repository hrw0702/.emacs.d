;; -*- coding: utf-8; lexical-binding: t; -*-

;; 万象输入法
(use-package rime
  :ensure t
  :custom
  (default-input-method "rime")
  (rime-posframe-properties
   (list :background-color "#849900"
         :foreground-color "#2693b3"
         :font "WenQuanYi Micro Hei"
         :internal-border-width 5))
  (rime-user-data-dir "~/.config/rime")
  (rime-show-candidate 'posframe))
(provide 'init-rime)
