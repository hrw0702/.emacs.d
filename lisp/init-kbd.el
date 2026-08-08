;; -*- coding: utf-8; lexical-binding: t; -*-

;; (keymap-set global-map "C-m" nil)
;; (keymap-set global-map "C-m" ctl-x-map)
(keymap-global-set "M-f" (keymap-lookup global-map "C-x"))

(global-set-key (kbd "M-k") 'previous-line)

(global-set-key (kbd "M-j") 'next-line)

(global-set-key (kbd "M-l") 'forward-char)

(global-set-key (kbd "M-h") 'backward-char)

(global-set-key (kbd "M-n") 'forward-word)
(global-set-key (kbd "M-p") 'backward-word)
(global-set-key (kbd "M-,") 'move-beginning-of-line)
(global-set-key (kbd "M-.") 'move-end-of-line)

;; (define-key key-translation-map (kbd "M-f") (kbd "C-x"))
;; (global-set-key (kbd "C-x l") 'windmove-right)
;; (global-set-key (kbd "C-x h") 'windmove-left)

;; (define-key key-translation-map (kbd "<escape>") (kbd "C-g"))
;; ;;(define-key key-translation-map (kbd "ESC") (kbd "C-g"))
;; (define-key key-translation-map (kbd "M-h") (kbd "<left>"))
;; (define-key key-translation-map (kbd "M-l") (kbd "<right>"))
;; (define-key key-translation-map (kbd "M-k") (kbd "<up>"))
;; (define-key key-translation-map (kbd "M-j") (kbd "<down>"))
;; (define-key key-translation-map (kbd "M-n") (kbd "M-f"))
;; (define-key key-translation-map (kbd "M-p") (kbd "M-b"))



;; (define-key key-translation-map (kbd "C-&") (kbd "C-S-<up>"))
;; (define-key key-translation-map (kbd "C-(") (kbd "S-<down>"))
;; (define-key key-translation-map (kbd "C-)") (kbd "C-S-<down>"))
;; (define-key key-translation-map (kbd "C-*") (kbd "S-<up>"))
;; (define-key key-translation-map (kbd "C-/") (kbd "H-/"))
;; (define-key key-translation-map (kbd "C-0") (kbd "C-<down>"))
;; (define-key key-translation-map (kbd "C-6") (kbd "C-h"))
;; (define-key key-translation-map (kbd "C-7") (kbd "C-<up>"))
;; (define-key key-translation-map (kbd "C-S-h") (kbd "H-S-h"))
;; (define-key key-translation-map (kbd "C-S-j") (kbd "S-<left>"))
;; (define-key key-translation-map (kbd "C-S-l") (kbd "S-<right>"))
;; (define-key key-translation-map (kbd "C-S-o") (kbd "C-S-<right>"))
;; (define-key key-translation-map (kbd "C-S-p") (kbd "C-S-e"))
;; (define-key key-translation-map (kbd "C-S-u") (kbd "C-S-<left>"))
;; (define-key key-translation-map (kbd "C-S-y") (kbd "C-S-a"))
;; (define-key key-translation-map (kbd "C-h") (kbd "H-h"))
;; (define-key key-translation-map (kbd "C-i") (kbd "H-i"))
;; (define-key key-translation-map (kbd "C-k") (kbd "C-c"))
;; (define-key key-translation-map (kbd "C-n") (kbd "C-/"))
;; (define-key key-translation-map (kbd "C-o") (kbd "C-<right>"))
;; (define-key key-translation-map (kbd "C-u") (kbd "C-<left>"))
;; (define-key key-translation-map (kbd "C-v") (kbd "C-y"))
;; (define-key key-translation-map (kbd "C-y") (kbd "C-a"))

(provide 'init-kbd)
