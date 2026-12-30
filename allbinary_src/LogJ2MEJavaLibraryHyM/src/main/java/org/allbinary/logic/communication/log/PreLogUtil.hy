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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
;ActualPlatform
(defclass PreLogUtil []
  (setv #^ str LOG_SUCCESS "org.allbinary: ")
  (defn __init__ [self]
    None)
  (defn [staticmethod] put [#^ str specialMessage #^ object anyType #^ str functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putOE specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putOE [#^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv className (. (CommonStrings.getInstance) EMPTY))
    (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) None)
      (setv className (java_new_string (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (print (if (is-not PreLogUtil.LOG_SUCCESS None) PreLogUtil.LOG_SUCCESS "null") :end "")
    (print (if (is-not message None) message "null"))
    None)
  (defn [staticmethod] putS [#^ str specialMessage #^ str className #^ str functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (PreLogUtil.putSE specialMessage className functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn [staticmethod] putSE [#^ str specialMessage #^ str className #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (print (if (is-not PreLogUtil.LOG_SUCCESS None) PreLogUtil.LOG_SUCCESS "null") :end "")
    (print (if (is-not message None) message "null"))
    None)
  (defn [staticmethod] getClassName [#^ object anyType]
    (return (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

