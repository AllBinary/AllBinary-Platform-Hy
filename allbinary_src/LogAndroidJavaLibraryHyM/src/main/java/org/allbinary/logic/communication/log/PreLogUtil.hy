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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
;ActualPlatform
(defclass PreLogUtil []
  (setv #^ str LABEL "org.allbinary")
  (defn __init__ [self]
    None)
  (defn [staticmethod] put [#^ str specialMessage #^ object anyType #^ str functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putOE specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putOE [#^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import android.util.Log [Log])
    (setv className PreLogUtil.LABEL)
    (setv actualClassName (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))
    (when (is-not actualClassName None)
      (setv className actualClassName))
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (Log.i PreLogUtil.LABEL message)
    None)
  (defn [staticmethod] putS [#^ str specialMessage #^ str className #^ str functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putSE specialMessage className functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putSE [#^ str specialMessage #^ str className #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import android.util.Log [Log])
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (Log.i className message)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogFormatUtil import LogFormatUtil
; from android.util.Log import Log

