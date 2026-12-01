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
  (defn [staticmethod] getInstanceD []
    (import org.allbinary.logic.communication.log.Log [Log])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv nullUtil (NullUtil.getInstance))
    (return (Log stringUtil.EMPTY_STRING nullUtil.NULL_OBJECT stringUtil.EMPTY_STRING nullUtil.NULL_OBJECT)))
  (defn [staticmethod] getInstanceNoF [specialMessage anyType exception]
    (import org.allbinary.logic.communication.log.Log [Log])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (Log specialMessage anyType (. (StringUtil.getInstance) EMPTY_STRING) exception)))
  (defn [staticmethod] getInstance [specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.Log [Log])
    (return (Log specialMessage anyType functionName exception)))
  (defn [staticmethod] getInstanceF [specialMessage anyType functionName]
    (import org.allbinary.logic.communication.log.Log [Log])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv nullUtil (NullUtil.getInstance))
    (return (Log specialMessage anyType functionName nullUtil.NULL_OBJECT))))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil

