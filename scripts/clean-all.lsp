;; clean-all.lsp - Purge everything and merge duplicates in one go
;; Command: CleanAll
;; Usage: APPLOAD -> CleanAll -> drawing is cleaned automatically
(defun c:CleanAll ( / )
  (command "_.PURGE" "_A" "*" "_N")
  (command "_.OVERKILL")
  (command "_.AUDIT" "_Y")
  (command "_.REGENALL")
  (princ "\nCleanup complete. See command line for details.")
  (princ)
)
(princ "\nclean-all.lsp loaded. Type CleanAll to run.")
(princ)
