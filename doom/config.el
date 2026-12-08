;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; Name and email live in ~/.doom.private.el, outside this repo
;; (setq user-full-name ""
;;      user-mail-address "")
(load (expand-file-name "~/.doom.private.el") t)


;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-unicode-font' -- for unicode glyphs
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-gruvbox)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/notes/org/")
(setq org-roam-directory (file-truename "~/notes/roam/"))

(setq org-roam-file-extensions '("org"))

;; Agenda: org notes in ~/notes/org, ~/notes/roam and ~/notes/sync-org (GTD).
;; Moved here from custom.el.
(defun my/org-agenda-refresh-files (&rest _)
  "Use every .org file under ~/notes/{org,roam,sync-org} as an agenda file.
Recomputed each time the agenda opens, so new notes are picked up without restarting."
  (setq org-agenda-files
        (mapcan (lambda (dir)
                  (when (file-directory-p dir)
                    (directory-files-recursively dir "\\.org\\'")))
                '("~/notes/org" "~/notes/roam" "~/notes/sync-org"))))
(advice-add 'org-agenda :before #'my/org-agenda-refresh-files)
(my/org-agenda-refresh-files)

;; Capture into the Syncthing folder (~/notes/sync-org) so it reaches the phone (beorg):
;; TODOs go to the refile.org inbox, plain notes to notes.org.
(setq +org-capture-todo-file "~/notes/sync-org/refile.org"
      +org-capture-notes-file "~/notes/sync-org/notes.org")

;; ---------------------------------------------------------------------------
;; Org rendering: LaTeX, images and Mermaid diagrams
;; (org-download from +dragndrop uses Doom's defaults: attachments by note ID)
;; ---------------------------------------------------------------------------
(after! org
  ;; LaTeX: crisp SVG previews (dvisvgm), rendered when the file opens
  (setq org-preview-latex-default-process 'dvisvgm
        org-startup-with-latex-preview t
        ;; Images: show inline; default width, override per image with
        ;; #+attr_org: :width 300
        org-startup-with-inline-images t
        org-image-actual-width '(600))
  (plist-put org-format-latex-options :scale 1.4)
  ;; Mermaid: C-c C-c on a block renders the image below it, no confirmation
  ;;   #+begin_src mermaid :file images/diagram.svg
  (setq org-confirm-babel-evaluate
        (lambda (lang _body) (not (string= lang "mermaid"))))
  (add-hook 'org-babel-after-execute-hook #'org-redisplay-inline-images))

;; Attachments: headings inherit the note's ID -> one attachment folder per note
;; (pasted images and diagrams end up together in org/.attach/<id>/)
(setq org-attach-use-inheritance t)

;; Mermaid blocks write to the note's attachment folder by default and create
;; missing dirs, so you only write :file — e.g. #+begin_src mermaid :file flow.svg
(setq org-babel-default-header-args:mermaid
      '((:results . "file") (:exports . "results") (:dir . attach) (:mkdirp . "yes")))

;; Show LaTeX source while the cursor is inside a formula, the preview elsewhere
(add-hook 'org-mode-hook #'org-fragtog-mode)

;; ---------------------------------------------------------------------------
;; Org-roam
;; ---------------------------------------------------------------------------
(setq org-roam-capture-templates
      '(("m" "main" plain "%?"
         :if-new (file+head "main/${slug}.org"
                            "#+title: ${title}\n")
         :immediate-finish t
         :unnarrowed t)
        ("r" "reference" plain "%?"
         :if-new (file+head "reference/${slug}.org"
                            "#+title: ${title}\n")
         :immediate-finish t
         :unnarrowed t)
        ("a" "article" plain "%?"
         :if-new (file+head "articles/${slug}.org"
                            "#+title: ${title}\n#+filetags: :article:\n")
         :immediate-finish t
         :unnarrowed t)
        ("d" "default" plain "%?"
         :if-new (file+head "%<%Y%m%d%H%M%S>-${slug}.org"
                            "#+title: ${title}\n")
         :unnarrowed t)))

(after! org-roam
  ;; Node type = the note's folder (main / reference / articles / project)
  (cl-defmethod org-roam-node-type ((node org-roam-node))
    "Return the TYPE of NODE."
    (condition-case nil
        (file-name-nondirectory
         (directory-file-name
          (file-name-directory
           (file-relative-name (org-roam-node-file node) org-roam-directory))))
      (error "")))
  (setq org-roam-node-display-template
        (concat "${type:15} ${title:*} " (propertize "${tags:10}" 'face 'org-tag)))
  (org-roam-db-autosync-mode +1)
  (require 'org-roam-protocol))

;; Your C-c n bindings (Doom also has them under SPC n r)
(map! "C-c n l" #'org-roam-buffer-toggle
      "C-c n f" #'org-roam-node-find
      "C-c n g" #'org-roam-graph
      "C-c n i" #'org-roam-node-insert
      "C-c n c" #'org-roam-capture
      "C-c n j" #'org-roam-dailies-capture-today)

;; Graph view in the browser, opened on demand: M-x org-roam-ui-open
(use-package! org-roam-ui
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start nil))

;; Input method: toggle with C-\ (Emacs default). The old "qq" insert-mode
;; dispatch was removed: it delayed every typed "q" by 0.25s.
;; (setq default-input-method "japanese")

;; Dictionaries configuration
(after! ispell
  (setq ispell-program-name "hunspell")
  
  ;; Set the combined dictionary as default
  (setq ispell-dictionary "en_US,es_CL")
	;; ispell-set-spellchecker-params has to be called
	;; before ispell-hunspell-add-multi-dic will work
	(ispell-set-spellchecker-params)
	(ispell-hunspell-add-multi-dic "en_US,es_CL"))


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
