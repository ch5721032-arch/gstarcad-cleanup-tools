;; dup-merge.lsp - Merge overlapping entities on the same layer
;; Command: DupMerge
;; Usage: APPLOAD -> DupMerge -> select area (or Enter for all)
(defun c:DupMerge ( / ss )
  (setq ss (ssget '((0 . "LINE,ARC,LWPOLYLINE"))))
  (if ss
    (command "_.OVERKILL" ss "" "_D")
    (command "_.OVERKILL" "" "_D")
  )
  (princ "\nDuplicate entities merged.")
  (princ)
)
(princ "\ndup-merge.lsp loaded. Type DupMerge to run.")
(princ)
