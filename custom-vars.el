;;; -*- lexical-binding: t -*-
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(company-show-quick-access t nil nil "Customized with use-package company")
 '(custom-safe-themes
   '("63340904038b5a6fae25d37273c53145d2dbf4fc2774cf14924e54e436c857bc"
     "967c23e9ba179b80560774419f081df22e7674aac23c5c550b817e4a1ce7d058"
     "10e330880269244ae45ae9e02fe6f55766da9e15036e7c7f07d7ce228195deb5"
     "05f1ee9db2c66cd715ab6d36ff949386c47dfff91a7df1f203d015b3ea304dbb"
     "ec717a4698b3fa398eb7f8214adba47d4f51bab42c3925ba0ffe3abc5f82712a"
     "dc2c2362c97ea9e14b94a0b2cb475987e43d96e8c7a92a7ca8937488cb0a9149"
     "38e6cfcd0936bf491547c7b0bd0fc4dacaac65306fe19b3f2a66acbd195151a4"
     "b89b6d95670712b8742f4391416483a29d4315323a218600590160e132c70ec8"
     "71b688e7ef7c844512fa7c4de7e99e623de99a2a8b3ac3df4d02f2cd2c3215e7"
     "b9c002dc827fb75b825da3311935c9f505d48d7ee48f470f0aa7ac5d2a595ab2"
     "58a6d3dd62eae891c457b8ab754358b3b15cad723ef26b207909fba832dcdc5c"
     "270e299f7e377f42685b6c179985302f4dce2afdf1d45bb170ea0dc47864d0c9"
     default))
 '(safe-local-variable-directories `(,(expand-file-name "~/dots")))
 '(safe-local-variable-values
   '((my-gptel-disabled . t)
     (eval let ((buf (current-buffer)))
	   (advice-add 'org-set-property :after
		       (lambda (&rest _)
			 (when (eq (current-buffer) buf)
			   (save-buffer) (org-anki-sync-entry)))))
     (eval highlight-regexp "^.* =" 'ansi-color-bright-white)
     (eval advice-add 'org-set-property :after
	   (lambda (&rest _)
	     (when
		 (eq (current-buffer)
		     (get-file-buffer buffer-file-name))
	       (save-buffer) (org-anki-sync-entry))))
     (eval highlight-regexp "হোয়ার্টন" 'ansi-color-bright-white)
     (eval advice-add 'org-set-property :after
	   (lambda (&rest _) (save-buffer) (org-anki-sync-entry)))
     (eval advice-add 'org-set-property :after
	   (lambda (&rest _) (org-anki-sync-entry)))
     (eval advice-add 'org-set-property :after #'org-anki-sync-entry)
     (org-refile-targets) (org-anki-ignored-tags "ignore")
     (org-anki-ignored-tags . "ignore")
     (eval evil-ex-define-cmd "org-anki-sync-entry"
	   #'org-anki-sync-entry)
     (org-anki-field-templates
      ("Wiktionary"
       ("Mnemonic" lambda (_it) (or (org-entry-get nil "MNEMONIC") ""))))
     (org-anki-ignored-tags . ignore)
     (org-anki-default-note-type . "Wiktionary"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(evil-goggles-change-face ((t (:inherit diff-removed))))
 '(evil-goggles-delete-face ((t (:inherit diff-removed))))
 '(evil-goggles-paste-face ((t (:inherit diff-added))))
 '(evil-goggles-undo-redo-add-face ((t (:inherit diff-added))))
 '(evil-goggles-undo-redo-change-face ((t (:inherit diff-changed))))
 '(evil-goggles-undo-redo-remove-face ((t (:inherit diff-removed))))
 '(evil-goggles-yank-face ((t (:inherit diff-changed))))
 '(org-level-1 ((t (:inherit outline-1 :height 1.7))))
 '(org-level-2 ((t (:inherit outline-2 :height 1.6))))
 '(org-level-3 ((t (:inherit outline-3 :height 1.5))))
 '(org-level-4 ((t (:inherit outline-4 :height 1.4))))
 '(org-level-5 ((t (:inherit outline-5 :height 1.3))))
 '(org-level-6 ((t (:inherit outline-5 :height 1.2))))
 '(org-level-7 ((t (:inherit outline-5 :height 1.1)))))
