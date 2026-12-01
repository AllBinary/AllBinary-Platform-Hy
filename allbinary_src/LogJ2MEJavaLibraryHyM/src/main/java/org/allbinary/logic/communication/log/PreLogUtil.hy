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
(import java.lang.System [System])
;ActualPlatform
(defclass PreLogUtil []
  (setv #^ str LOG_SUCCESS "org.allbinary: ")
  (defn __init__ [self]
    None)
  (defn [staticmethod] put [specialMessage anyType functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putOE specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putOE [specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv className (. (CommonStrings.getInstance) EMPTY))
    (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) None)
      (setv className (str (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (print PreLogUtil.LOG_SUCCESS :end "")
    (print message)
    None)
  (defn [staticmethod] putS [specialMessage className functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putSE specialMessage className functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putSE [specialMessage className functionName exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (print PreLogUtil.LOG_SUCCESS :end "")
    (print message)
    None)
  (defn [staticmethod] getClassName [anyType]
    (return (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

