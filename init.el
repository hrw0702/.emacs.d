;; -*- coding: utf-8; lexical-binding: t; -*-

;;; Code:

;; Without this comment emacs25 adds (package-initialize) here
;; (package-initialize)

(let* ((minver "28.1"))
  (when (version< emacs-version minver)
    (error "Emacs v%s or higher is required" minver)))

(setq user-init-file (or load-file-name (buffer-file-name)))
(setq user-emacs-directory (file-name-directory user-init-file))

(defvar my-debug nil "Enable debug mode.")

(setq *is-a-mac* (eq system-type 'darwin))
(setq *win64* (eq system-type 'windows-nt))
(setq *cygwin* (eq system-type 'cygwin) )
(setq *linux* (or (eq system-type 'gnu/linux) (eq system-type 'linux)) )
(setq *unix* (or *linux* (eq system-type 'usg-unix-v) (eq system-type 'berkeley-unix)) )
(setq *emacs29* (>= emacs-major-version 29))

;; don't GC during startup to save time
(unless (bound-and-true-p my-computer-has-smaller-memory-p)
  (setq gc-cons-percentage 0.6)
  (setq gc-cons-threshold most-positive-fixnum))

;; {{ emergency security fix
;; https://bugs.debian.org/766397
(with-eval-after-load 'enriched
  (defun enriched-decode-display-prop (start end &optional param)
    (list start end)))
;; }}

(setq *no-memory* (cond
                   (*is-a-mac*
                    ;; @see https://discussions.apple.com/thread/1753088
                    ;; "sysctl -n hw.physmem" does not work
                    (<= (string-to-number (shell-command-to-string "sysctl -n hw.memsize"))
                        (* 4 1024 1024)))
                   (*linux* nil)
                   (t nil)))

(defconst my-emacs-d (file-name-as-directory user-emacs-directory)
  "Directory of emacs.d.")

(defconst my-site-lisp-dir (concat my-emacs-d "site-lisp")
  "Directory of site-lisp.")

(defconst my-lisp-dir (concat my-emacs-d "lisp")
  "Directory of personal configuration.")

;; Light weight mode, fewer packages are used.
(setq my-lightweight-mode-p (and (boundp 'startup-now) (eq startup-now t)))

(defun require-init (pkg &optional maybe-disabled)
  "Load PKG if MAYBE-DISABLED is nil or it's nil but start up in normal slowly."
  (when (or (not maybe-disabled) (not my-lightweight-mode-p))
    (or (require pkg nil t)
    (load (file-truename (format "%s/%s" my-lisp-dir pkg)) t t))))

(defun my-add-subdirs-to-load-path (lisp-dir)
  "Add sub-directories under LISP-DIR into `load-path'."
  (let* ((default-directory lisp-dir))
    (setq load-path
          (append
           (delq nil
                 (mapcar (lambda (dir)
                           (unless (string-match "^\\." dir)
                             (expand-file-name dir)))
                         (directory-files lisp-dir)))
           load-path))))

;; @see https://www.reddit.com/r/emacs/comments/3kqt6e/2_easy_little_known_steps_to_speed_up_emacs_start/
;; Normally file-name-handler-alist is set to
;; (("\\`/[^/]*\\'" . tramp-completion-file-name-handler)
;; ("\\`/[^/|:][^/|]*:" . tramp-file-name-handler)
;; ("\\`/:" . file-name-non-special))
;; Which means on every .el and .elc file loaded during start up, it has to runs those regexps against the filename.



(defun set-font (english chinese english-size chinese-size)
   (set-face-attribute 'default nil :font
                       (format   "%s:pixelsize=%d"  english english-size))
   (dolist (charset '(kana han symbol cjk-misc bopomofo))
     (set-fontset-font (frame-parameter nil 'font) charset
                       (font-spec :family chinese :size chinese-size))))

(set-font   "JetBrainsMono Nerd Font Mono" "WenQuanYi Zen Hei Mono" 14 14)
;; (set-font   "Ioskeley Mono" "WenQuanYi Zen Hei Mono" 14 14)

;; WSL pgtk专用配置: 复制到 windows 剪贴板（解决中文乱码）
(when (and (eq system-type 'gnu/linux)
           (getenv "WSL_DISTRO_NAME"))
  ;; 1. Windows → Emacs：解决中文乱码
  (set-clipboard-coding-system 'gbk)

  ;; 2. Emacs → Windows：用 wl-copy 绕过 WSLg 的粘贴 bug
  ;;    （比 clip.exe 更干净，不会出现 clip.exe 窗口闪一下的问题）
  (setq wl-copy-process nil)
  (defun wl-copy (text)
    (setq wl-copy-process
          (make-process :name "wl-copy"
                        :buffer nil
                        :command '("wl-copy" "-f" "-n")
                        :connection-type 'pipe
                        :noquery t))
    (process-send-string wl-copy-process text)
    (process-send-eof wl-copy-process))

  (defun wl-paste ()
    (if (and wl-copy-process (process-live-p wl-copy-process))
        nil  ; 如果 Emacs 自己是剪贴板所有者，返回 nil 避免循环
      (shell-command-to-string "wl-paste -n | tr -d \r")))

  (setq interprogram-cut-function 'wl-copy)
  (setq interprogram-paste-function 'wl-paste))

;; (use-package solarized-theme
;;   :ensure t
;;   :config
;;   (load-theme 'solarized-dark t))

;; 先用命令下载主题 M-x:package-install doom-theme
(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  (load-theme 'doom-solarized-dark-high-contrast t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

(push (expand-file-name "lisp/" user-emacs-directory) load-path)
(push (expand-file-name "lisp/lang" user-emacs-directory) load-path)
(dolist (entry (directory-files-and-attributes
                (expand-file-name "extension" user-emacs-directory) t "\\`[^.]"))
  (when (eq t (cadr entry))
    (push (car entry) load-path)))

;; 包裹加载逻辑，让 file-name-handler-alist 优化真正生效
(let* ((file-name-handler-alist nil)
       (gc-cons-threshold most-positive-fixnum)
       (gc-cons-percentage 0.6))
  (require-init 'init-autoload)
  (require-init 'init-melpa)
  (require-init 'init-company)
  (require-init 'init-ivy)
  ;; (require-init 'init-cc-mode)
  ;; (require-init 'init-windows)
  (require-init 'init-yasnippet)
  (require-init 'init-rime)
  (require-init 'init-keymap)
  (require-init 'init-lang)
  (require-init 'init-lsp)
  (require-init 'init-editor)
  (require-init 'init-font)
  ;;(require-init 'init-kbd)
)
(setq custom-file "~/.emacs.d/custom.el")
(load custom-file t)
