;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; 
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.gui.dialog
(import __future__ [annotations])
(import sys)
(import org.allbinary.gui.dialog.CloseJDialogListenerInterface [CloseJDialogListenerInterface])
(defclass ExitCloseListener [CloseJDialogListenerInterface]
  (defn __init__ [self]
    None)
  (defn onClose [self]
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (exit (- 1)))
    None))


