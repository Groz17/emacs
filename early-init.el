;; -*- lexical-binding: t; -*-

(setq package-enable-at-startup nil)

(defvar org-contacts-capf-completing nil)

;; Hide only known startup noise from distro files and optional package references.
(defun gz/suppress-known-startup-warnings (original type message &rest args)
  (let ((category (if (consp type) (car type) type)))
    (unless
        (or (and (eq category 'files)
                 (stringp message)
                 (string-match-p "Missing.*lexical-binding" message)
                 (or (string-match-p "cmake-init\\.el" message)
                     (string-match-p "mercurial-site-start\\.el" message)))
            (and (eq category 'native-compiler)
                 (stringp message)
                 (string-match-p
                  "Warning: the function .* is not known to be defined\\."
                  message)))
      (apply original type message args))))

(advice-add 'display-warning :around #'gz/suppress-known-startup-warnings)

(require 'bytecomp)
(defun gz/suppress-quoted-condition-case-warning
    (original form format-string &rest args)
  (if (and (equal form '(quote error))
           (stringp format-string)
           (string-match-p
            "`condition-case' condition should not be quoted"
            format-string))
      nil
    (apply original form format-string args)))

(advice-add 'byte-compile-warn-x :around
            #'gz/suppress-quoted-condition-case-warning)

;; Avoid first-frame flicker by setting frame chrome before it is drawn.
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)
(setq frame-inhibit-implied-resize t)

;; Do not repaint intermediate startup states (prevents visible flash).
(setq inhibit-redisplay t)
(add-hook 'window-setup-hook
          (lambda ()
            (setq inhibit-redisplay nil)
            (redisplay)))

;; Startup acceleration: relax GC and skip expensive file handlers during init.
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

(defvar gz/file-name-handler-alist file-name-handler-alist)
(setq file-name-handler-alist nil)

;; Better throughput for long lines during early startup.
(setq-default bidi-display-reordering 'left-to-right
              bidi-paragraph-direction 'left-to-right)
(setq bidi-inhibit-bpa t
      long-line-threshold 1000
      inhibit-compacting-font-caches t)

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 64 1024 1024)
                  gc-cons-percentage 0.1
                  file-name-handler-alist gz/file-name-handler-alist)
            (garbage-collect)))
