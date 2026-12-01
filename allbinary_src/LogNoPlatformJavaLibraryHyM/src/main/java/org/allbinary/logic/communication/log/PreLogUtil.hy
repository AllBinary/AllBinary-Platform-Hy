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
;NoPlatform
(import __future__ [annotations])
(defclass PreLogUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] put [specialMessage anyType functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putOE specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putOE [specialMessage anyType functionName exception]
    (raise (RuntimeError)))
  (defn [staticmethod] putSE [specialMessage className functionName exception]
    (raise (RuntimeError))))

; from org.allbinary.logic.NullUtil import NullUtil

