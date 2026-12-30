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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogUtil []
  (setv #^ LogUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.logFormatUtil (LogFormatUtil.getInstance))
    (setv self.LABEL "org.allbinary")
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
    (import org.allbinary.logic.NullUtil [NullUtil])
    (self.put specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn putFS [self #^ str specialMessage #^ str string #^ str functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (self.putS specialMessage string functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn put [self #^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv className self.LABEL)
    (setv className (java_new_string (str (. (StringMaker) (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType)))) (append self.commonSeps.COLON) (append (format (& (. (TsUtil.getInstance) (hashCode anyType)) 0xffffffff) "x"))))))
    (setv message (self.logFormatUtil.get className functionName specialMessage exception))
    (android.util.Log.i self.LABEL message)
    None)
  (defn putS [self #^ str specialMessage #^ str string #^ str functionName #^ object exception]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv className self.LABEL)
    (setv className (java_new_string (str (. (StringMaker) (append string) (append self.commonSeps.COLON) (append (format (& (. (TsUtil.getInstance) (hashCode string)) 0xffffffff) "x"))))))
    (setv message (self.logFormatUtil.get className functionName specialMessage exception))
    (android.util.Log.i self.LABEL message)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
(import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
(defn _LogUtil_instance []
  (return (LogUtil)))

(lazy_static LogUtil "instance" _LogUtil_instance)

