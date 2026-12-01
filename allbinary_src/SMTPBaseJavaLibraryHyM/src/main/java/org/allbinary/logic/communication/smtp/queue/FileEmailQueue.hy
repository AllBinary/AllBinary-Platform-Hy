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
; package org.allbinary.logic.communication.smtp.queue
(import __future__ [annotations])
(defclass FileEmailQueue []
  (defn _init_fields [self]
    (when (not-in "domDocumentQueueInterface" (vars self))
      (setv self.domDocumentQueueInterface None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from org.allbinary.data.tree.dom.document.DomDocumentQueueInterface import DomDocumentQueueInterface

