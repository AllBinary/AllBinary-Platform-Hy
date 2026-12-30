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
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogUtil []
  (setv #^ LogUtil instance None)
  (defn _init_fields [self]
    (setv self.logger (Logger.getLogger (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name LogUtil))))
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
    (import org.allbinary.logic.NullUtil [NullUtil])
    (self.put specialMessage anyType functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn putFS [self #^ str specialMessage #^ str className #^ str functionName]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (self.putS specialMessage className functionName (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn put [self #^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv className (. (CommonStrings.getInstance) EMPTY))
      (setv clazz (type anyType))
      (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz)) None)
        (setv className (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz))))
      (setv message (self.logFormatUtil.getS className functionName specialMessage))
      (if (is-not exception None)
        (self.logger.log Level.SEVERE message exception)
        (self.logger.log Level.INFO message))
      (except [e Exception]
        None))
    None)
  (defn putS [self #^ str specialMessage #^ str className #^ str functionName #^ object exception]
    (try
      (setv message (self.logFormatUtil.getS className functionName specialMessage))
      (if (is-not exception None)
        (self.logger.log Level.SEVERE message exception)
        (self.logger.log Level.INFO message))
      (except [e Exception]
        None))
    None))

; from java.util.logging.Level import Level
; from java.util.logging.Logger import Logger
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
(defn _LogUtil_instance []
  (return (LogUtil)))

(lazy_static LogUtil "instance" _LogUtil_instance)

