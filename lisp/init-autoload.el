;; -*- coding: utf-8; lexical-binding: t; -*-

(electric-pair-mode t)                       ; 自动补全括号
(add-hook 'prog-mode-hook #'show-paren-mode) ; 编程模式下，光标在括号上时高亮另一个括号
;; (column-number-mode t)                       ; 在 Mode line 上显示列号
(global-auto-revert-mode t)                  ; 当另一程序修改了文件时，让 Emacs 及时刷新 Buffer
(delete-selection-mode t)                    ; 选中文本后输入文本会替换文本（更符合我们习惯了的其它编辑器的逻辑）
(setq inhibit-startup-message t)             ; 关闭启动 Emacs 时的欢迎界面
(setq make-backup-files nil)                 ; 关闭文件自动备份
(add-hook 'prog-mode-hook #'hs-minor-mode)   ; 编程模式下，可以折叠代码块
(global-display-line-numbers-mode 1)         ; 在 Window 显示行号
(tool-bar-mode -1)                           ; （熟练后可选）关闭 Tool bar
;;; 关闭菜单栏
(menu-bar-mode -1)
(when (display-graphic-p) (toggle-scroll-bar -1)) ; 图形界面时关闭滚动条
(savehist-mode 1)                            ; （可选）打开 Buffer 历史记录保存
(setq display-line-numbers-type 'relative)   ; （可选）显示相对行号
;;(set-face-attribute 'linum nil :foreground "#8394aa" :background "#aa2b36")
(add-to-list 'default-frame-alist '(width . 100))  ; （可选）设定启动图形界面时的初始 Frame 宽度（字符数）
(add-to-list 'default-frame-alist '(height . 45)) ; （可选）设定启动图形界面时的初始 Frame 高度（字符数）
;;; 关闭启动屏幕并移除scratch缓冲区中的默认消息
(setq inhibit-startup-screen t)
(setq inhibit-scratch-message t)
;; 不要总是没完没了的问yes or no, 为什么不能用y/n
(fset 'yes-or-no-p 'y-or-n-p)
;; 防止页面滚动时跳动,scroll-margin 3可以在靠近屏幕边沿3行时就开始滚动,可以很好的看到上下文
(setq scroll-margin 5
      scroll-conservatively 10000)
;;关闭自动保存模式
(setq auto-save-mode nil)
;;不生成 #filename# 临时文件
(setq auto-save-default nil)

;; 暗色主题下光标颜色设置一下
(set-cursor-color "#b7f900")
;;(setq-default cursor-type 'bar)
;; 修改当前行行号颜色
(set-face-foreground 'line-number-current-line "#b7f900")
(set-face-background 'line-number-current-line "#484eb6")
;;光标靠近鼠标指针时，让鼠标指针自动让开
(mouse-avoidance-mode 'animate)


;; backup and autosave
(setq backup-directory-alist `((".*" . ,(expand-file-name "backup" user-emacs-directory))))
(setq version-control t)
(setq delete-old-versions t)

;; move to trash
(setq delete-by-moving-to-trash t)
(setq trash-directory "~/.Trash/")

(setq custom-file (locate-user-emacs-file "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file))


;; electric [built-in]
(electric-pair-mode t)
(electric-indent-mode t)
(electric-layout-mode t)


;;; 为选中的代码加注释/去注释
;; (global-set-key (kbd "C-c f") 'comment-or-uncomment-region)

;;; ### Coding ###
;;; --- 编码设置
(setq default-buffer-file-coding-system 'utf-8) ;缓存文件编码
(setq default-file-name-coding-system 'utf-8) ;文件名编码
(setq default-keyboard-coding-system 'utf-8) ;键盘输入编码
(setq default-sendmail-coding-system 'utf-8) ;发送邮件编码
(setq default-terminal-coding-system 'utf-8) ;终端编码

;;; ### Indent ###
;;; --- 缩进设置
(setq-default indent-tabs-mode t) ;默认不用空格替代TAB
(setq default-tab-width 4) ;设置TAB默认的宽度
(dolist (hook (list ;设置用空格替代TAB的模式
               'emacs-lisp-mode-hook
               'lisp-mode-hook
               'lisp-interaction-mode-hook
               'scheme-mode-hook
               'c-mode-hook
               'c++-mode-hook
               'java-mode-hook
               'haskell-mode-hook
               'asm-mode-hook
               'emms-tag-editor-mode-hook
               'sh-mode-hook
               ))
  (add-hook hook '(lambda () (setq indent-tabs-mode nil))))

;;F9:格式化代码，以使代码缩进清晰，容易阅读
(global-set-key [f9] 'c-indent-line-or-region)
;;F10:注释 / 取消注释
;;;(global-set-key [f10] 'comment-or-uncomment-region)

(provide 'init-autoload)
;;; init-autoload.el ends here

