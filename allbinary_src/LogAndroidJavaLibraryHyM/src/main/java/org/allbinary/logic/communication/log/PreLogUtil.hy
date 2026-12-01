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
(defclass PreLogUtil []
  (setv #^ str LABEL "org.allbinary")
  (defn __init__ [self]
    None)
  (defn [staticmethod] put [specialMessage anyType functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putOE specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putOE [specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (setv className PreLogUtil.LABEL)
    (setv actualClassName (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))
    (when (is-not actualClassName None)
      (setv className actualClassName))
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (android.util.Log.i PreLogUtil.LABEL message)
    None)
  (defn [staticmethod] putS [specialMessage className functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putSE specialMessage className functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putSE [specialMessage className functionName exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (android.util.Log.i className message)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogFormatUtil import LogFormatUtil

