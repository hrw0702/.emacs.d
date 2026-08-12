;;; -*- lexical-binding: t -*-

;; 需要安装相应字体
(when (display-graphic-p)
  ;; Default
  (cl-loop for font in '("Iosevka Nerd Font Mono")
           for spec = (font-spec :family font)
           when (find-font spec)
           return (set-face-attribute 'default nil :family font :height 120))
  ;; Unicode
  (cl-loop for font in '("Segoe UI" "Arial Unicode MS")
           for spec = (font-spec :family font)
           when (find-font spec)
           return (set-fontset-font t 'unicode spec))
  ;; Chinese
  ;; (cl-loop for font in '("PingFang SC" "Sarasa Term SC Nerd" "Microsoft YaHei" "DengXian" "Simhei")
  (cl-loop for font in '("LXGW WenKai Mono" "Sarasa Term SC Nerd" "Microsoft YaHei" "DengXian" "Simhei")
           for spec = (font-spec :family font)
           when (find-font spec)
           return (set-fontset-font t 'han spec nil 'prepend))
  ;; Symbol
  (cl-loop for font in '("Segoe UI Symbol" "Apple Symbols" "Symbola" "Symbol")
           for spec = (font-spec :family font)
           when (find-font spec)
           return (set-fontset-font t 'symbol spec nil 'prepend))
  ;; Emoji
  (cl-loop for font in '("Noto Color Emoji" "Segoe UI Emoji" "Apple Color Emoji")
           for spec = (font-spec :family font)
           when (find-font spec)
           return (set-fontset-font t 'emoji spec nil 'prepend)))

(dolist (chars '("::" "..." "->" "=>" "<=" ">=" "!==" "!=" "===" "=="))
  (set-char-table-range
   composition-function-table
   (aref chars 0)
   (nconc (char-table-range composition-function-table (aref chars 0))
          (list (vector (regexp-quote chars) 0 'font-shape-gstring)))))

(provide 'init-font)
