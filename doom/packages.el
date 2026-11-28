;; -*- no-byte-compile: t; -*-
;;; $DOOMDIR/packages.el

;; To install a package with Doom you must declare it here and run 'doom sync'
;; on the command line, then restart Emacs for the changes to take effect.
;; See `C-h f package!' for the full recipe syntax.

;; Graph view of org-roam notes in the browser (M-x org-roam-ui-open)
(package! org-roam-ui
  :recipe (:host github :repo "org-roam/org-roam-ui"))

;; Auto-toggle LaTeX previews: code under the cursor, rendered formula elsewhere
(package! org-fragtog)

;; Mermaid diagrams in org-babel blocks (needs: brew install mermaid-cli)
(package! ob-mermaid)

;; Removed:
;; - vterm: already provided by the :term vterm module
;; - pangu-spacing: its config was commented out (unused)
