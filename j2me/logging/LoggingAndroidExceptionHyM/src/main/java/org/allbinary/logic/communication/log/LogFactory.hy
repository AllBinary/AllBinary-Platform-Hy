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
;ActualPlatform
(import __future__ [annotations])
(defclass LogFactory []
  (defn [staticmethod] getInstance [specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.Log [Log])
    (return (Log specialMessage anyType functionName exception)))
  (defn [staticmethod] getInstanceF [specialMessage anyType functionName]
    (return None))
  (defn [staticmethod] getInstanceSE [specialMessage className functionName exception]
    (return (LogFactory.getInstance specialMessage className functionName exception))))


