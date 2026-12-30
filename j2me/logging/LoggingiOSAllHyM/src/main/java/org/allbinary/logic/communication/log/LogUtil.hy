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
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogUtil []
  (setv #^ LogUtil instance None)
  (setv #^ str LOG_SUCCESS "org.allbinary: ")
  (defn _init_fields [self]
    (setv self.logFormatUtil (LogFormatUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return LogUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn putL [self #^ Log log]
    (setv specialMessage (log.getSpecialMessage))
    (setv anyType (log.getObject))
    (setv functionName (log.getFunctionName))
    (setv exception (log.getThrowable))
    (self.put specialMessage anyType functionName exception)
    None)
  (defn putF [self #^ str specialMessage #^ object anyType #^ str functionName]
    (import org.allbinary.logic.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv className (. (CommonStrings.getInstance) EMPTY))
    (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) None)
      (setv className (java_new_string (str (. (StringMaker) (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType)))) (append (. (CommonSeps.getInstance) COLON)) (append (format (& (. (TsUtil.getInstance) (hashCode anyType)) 0xffffffff) "x")))))))
    (setv message (self.logFormatUtil.getS className functionName specialMessage))
    (print (if (is-not LogUtil.LOG_SUCCESS None) LogUtil.LOG_SUCCESS "null") :end "")
    (print (if (is-not message None) message "null"))
    None)
  (defn putFS [self #^ str specialMessage #^ str className #^ str functionName]
    (import org.allbinary.logic.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv className (java_new_string (str (. (StringMaker) (append className) (append (. (CommonSeps.getInstance) COLON)) (append (format (& (. (TsUtil.getInstance) (hashCode self.anyType)) 0xffffffff) "x"))))))
    (setv message (self.logFormatUtil.getS className functionName specialMessage))
    (print (if (is-not LogUtil.LOG_SUCCESS None) LogUtil.LOG_SUCCESS "null") :end "")
    (print (if (is-not message None) message "null"))
    None)
  (defn put [self #^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.logic.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv className (. (CommonStrings.getInstance) EMPTY))
    (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) None)
      (setv className (java_new_string (str (. (StringMaker) (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType)))) (append (. (CommonSeps.getInstance) COLON)) (append (format (& (. (TsUtil.getInstance) (hashCode anyType)) 0xffffffff) "x")))))))
    (setv message (self.logFormatUtil.get className functionName specialMessage exception))
    (print (if (is-not LogUtil.LOG_SUCCESS None) LogUtil.LOG_SUCCESS "null") :end "")
    (print (if (is-not message None) message "null"))
    None))

; from org.allbinary.logic.TsUtil import TsUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
(defn _LogUtil_instance []
  (return (LogUtil)))

(lazy_static LogUtil "instance" _LogUtil_instance)

