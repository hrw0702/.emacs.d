;; -*- coding: utf-8; lexical-binding: t; -*-

;; 万象输入法,快捷键是 ctrl-\
(use-package rime
  :ensure t
  :custom
  (default-input-method "rime")
  (rime-posframe-properties
   (list :background-color "#362b00"
         :foreground-color "#8236d3"
         :font "WenQuanYi Micro Hei"
         :internal-border-width 10))

  (rime-user-data-dir "~/.config/rime")
  (rime-show-candidate 'posframe))

(provide 'init-rime)
