;; -*- coding: utf-8; lexical-binding: t; -*-

;; ============================================
;; 辅助函数定义
;; ============================================

(defun my-run-with-idle-timer (secs func)
  "在空闲 SECS 秒后执行 FUNC（只执行一次）。"
  (run-with-idle-timer secs nil func))

(defun my-setup-extra-keymap (key-alist prompt &optional default-func)
  "创建临时键盘映射，用于执行 KEY-ALIST 中的命令。
KEY-ALIST 格式：((key . command) ...)
PROMPT 显示提示信息。
DEFAULT-FUNC 默认执行的命令（按回车时）。"
  (let ((map (make-sparse-keymap)))
    (dolist (item key-alist)
      (define-key map (kbd (car item)) (cdr item)))
    (define-key map (kbd "q") 'keyboard-escape-quit)
    (define-key map (kbd "RET") (or default-func 'keyboard-escape-quit))
    (set-transient-map map t (lambda () (message "Exit"))))
  (message prompt))

;; ============================================
;; 窗口编号配置（使用 winum）
;; ============================================

;; 确保 window-numbering 被禁用
(when (featurep 'window-numbering)
  (window-numbering-mode -1))

;; 使用 winum
(require 'winum)

;; 基本配置
(setq winum-format "[%s]")
(setq winum-mode-line-position 0)

;; ============================================
;; 核心修复：当前窗口高亮，其他正常显示
;; ============================================
;;
;; winum 只有一个 winum-face，会被应用到所有窗口。
;; 如果设置背景色，所有窗口编号都会有背景，无法区分当前/其他窗口。
;;
;; 正确做法：只设置前景色，不设置背景。
;; 这样当前窗口编号继承 mode-line 背景（高亮），
;; 其他窗口编号继承 mode-line-inactive 背景（暗淡），
;; 自然形成当前窗口高亮、其他正常显示的效果。
;;
(set-face-attribute 'winum-face nil
                    :foreground "DeepPink"
                    :background 'unspecified   ;; 关键：不覆盖背景，继承 mode-line
                    :weight 'bold)

;; ============================================
;; 快捷键：M-1 到 M-9 选择窗口
;; ============================================
;;
;; 注意：winum-keymap 默认绑定在 winum-keymap-prefix（默认 C-x w）下。
;; 如果要直接用 M-1 ~ M-9，需要 global-set-key 或设置前缀为 nil。
;;
(setq winum-keymap-prefix nil)  ;; 禁用前缀，避免冲突

(dolist (binding '(("M-0" . winum-select-window-0-or-10)
                   ("M-1" . winum-select-window-1)
                   ("M-2" . winum-select-window-2)
                   ("M-3" . winum-select-window-3)
                   ("M-4" . winum-select-window-4)
                   ("M-5" . winum-select-window-5)
                   ("M-6" . winum-select-window-6)
                   ("M-7" . winum-select-window-7)
                   ("M-8" . winum-select-window-8)))
  (global-set-key (kbd (car binding)) (cdr binding)))

;; 激活 winum
(winum-mode 1)

;; ============================================
;; Winner 模式（窗口布局撤销/重做）
;; ============================================

(winner-mode 1)

(defun my-transient-winner-undo ()
  "使用临时快捷键执行 winner-undo/redo。"
  (interactive)
  (my-setup-extra-keymap '(("u" . winner-undo)
                           ("r" . winner-redo))
                         "Winner: [u]ndo [r]edo [q]uit"
                         'winner-undo))

(global-set-key (kbd "C-x 4 u") 'my-transient-winner-undo)

;; ============================================
;; Ace-Window 配置
;; ============================================

(global-set-key (kbd "C-x o") 'ace-window)

(with-eval-after-load 'ace-window
  (setq aw-background nil)
  (setq aw-char-position 'top-left)
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)))

;; ============================================
;; 基础窗口操作
;; ============================================

(global-set-key (kbd "C-x 2") 'split-window-vertically)
(global-set-key (kbd "C-x 3") 'split-window-horizontally)

;; ============================================
;; 窗口操作辅助函数
;; ============================================

(defun scroll-other-window-up ()
  "向上滚动另一个窗口。"
  (interactive)
  (scroll-other-window '-))

(defun my-toggle-two-split-window ()
  "切换两个窗口的布局（垂直↔水平）。"
  (interactive)
  (when (= (count-windows) 2)
    (let* ((this-win-buffer (window-buffer))
           (next-win-buffer (window-buffer (next-window)))
           (this-win-edges (window-edges (selected-window)))
           (next-win-edges (window-edges (next-window)))
           (this-win-2nd (not (and (<= (car this-win-edges)
                                       (car next-win-edges))
                                   (<= (cadr this-win-edges)
                                       (cadr next-win-edges)))))
           (splitter
            (if (= (car this-win-edges)
                   (car (window-edges (next-window))))
                'split-window-horizontally
              'split-window-vertically)))
      (delete-other-windows)
      (let* ((first-win (selected-window)))
        (funcall splitter)
        (if this-win-2nd (other-window 1))
        (set-window-buffer (selected-window) this-win-buffer)
        (set-window-buffer (next-window) next-win-buffer)
        (select-window first-win)
        (if this-win-2nd (other-window 1))))))

(defun my-rotate-windows ()
  "顺时针旋转窗口中的缓冲区。"
  (interactive)
  (let ((windows (window-list))
        (num (count-windows)))
    (cond
     ((<= num 1)
      (message "无法旋转单个窗口！"))
     (t
      (let ((buffers (mapcar #'window-buffer windows))
            (starts (mapcar #'window-start windows)))
        (dotimes (i num)
          (let* ((next-idx (mod (1+ i) num))
                 (win (nth i windows)))
            (set-window-buffer win (nth next-idx buffers))
            (set-window-start win (nth next-idx starts))))
        (message "Rotated %d windows" num))))))

(defun my-toggle-full-window ()
  "切换当前窗口的完整视图。"
  (interactive)
  (if (window-parent)
      (delete-other-windows)
    (condition-case nil
        (winner-undo)
      (error (message "No winner history to restore")))))

(defun my-split-window-right-and-focus ()
  "水平分割并聚焦新窗口。"
  (interactive)
  (split-window-right)
  (windmove-right))

(defun my-split-window-below-and-focus ()
  "垂直分割并聚焦新窗口。"
  (interactive)
  (split-window-below)
  (windmove-down))

(defun my-kill-buffer-and-window ()
  "关闭当前缓冲区和窗口。"
  (interactive)
  (kill-buffer (current-buffer))
  (when (> (count-windows) 1)
    (delete-window)))

;; ============================================
;; 窗口操作菜单
;; ============================================

(defun my-windows-setup ()
  "窗口操作的临时菜单。"
  (interactive)
  (my-setup-extra-keymap
   '(("k" . enlarge-window)
     ("j" . shrink-window)
     ("l" . enlarge-window-horizontally)
     ("h" . shrink-window-horizontally)
     ("b" . balance-windows)
     ("t" . my-toggle-two-split-window)
     ("c" . my-kill-buffer-and-window)
     ("r" . my-rotate-windows)
     ("f" . my-toggle-full-window))
   "Window: [r]otate [t]oggle-split [hjkl]resize [b]alance [c]lose [f]ull [q]uit"
   nil))

(global-set-key (kbd "C-c C-r") 'my-windows-setup)

;; ============================================
;; 快捷键
;; ============================================

(windmove-default-keybindings 'meta)

(global-set-key (kbd "C-x 1") 'delete-other-windows)
(global-set-key (kbd "C-x 0") 'delete-window)

(global-set-key (kbd "<S-left>") 'shrink-window-horizontally)
(global-set-key (kbd "<S-right>") 'enlarge-window-horizontally)
(global-set-key (kbd "<S-up>") 'shrink-window)
(global-set-key (kbd "<S-down>") 'enlarge-window)

;; ============================================
;; 提供模块
;; ============================================

(provide 'init-windows)
