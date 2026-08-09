;; -*- coding: utf-8; lexical-binding: t; -*-

;; 快速选择
(use-package expand-region
  :ensure t
  :bind ("M-RET" . er/expand-region))
;; 修改移动按键
;; (global-set-key (kbd "M-k") 'previous-line)
;; (global-set-key (kbd "M-j") 'next-line)
;; (global-set-key (kbd "M-l") 'forward-char)
;; (global-set-key (kbd "M-h") 'backward-char)
;; (global-set-key (kbd "M-n") 'forward-word)
;; (global-set-key (kbd "M-p") 'backward-word)
;; (global-set-key (kbd "M-,") 'move-beginning-of-line)
;; (global-set-key (kbd "M-.") 'move-end-of-line)

(provide 'init-keymap)
