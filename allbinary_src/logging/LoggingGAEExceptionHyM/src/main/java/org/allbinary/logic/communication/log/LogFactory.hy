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
; package org.allbinary.logic.communication.log
(import __future__ [annotations])
(defclass LogFactory []
  (defn [staticmethod] getInstance [specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.Log [Log])
    (return (Log specialMessage anyType functionName exception)))
  (defn [staticmethod] getInstanceF [specialMessage anyType functionName]
    (import org.allbinary.logic.communication.log.Log [Log])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (Log specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT)))))

; from org.allbinary.logic.NullUtil import NullUtil

