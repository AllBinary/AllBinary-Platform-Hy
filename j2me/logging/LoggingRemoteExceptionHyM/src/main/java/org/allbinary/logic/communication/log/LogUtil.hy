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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import traceback)
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogUtil []
  (setv #^ LogUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.MESSAGE "message")
    (setv self.isFirstException True)
    (setv self.timeDelayHelper (TimeDelayHelper 200000))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (setv self.stringBuffer (StringMaker))
    None)
  (defn [staticmethod] getInstance []
    (return LogUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn putL [self #^ Log log]
    (when (is log None)
      (return))
    (setv specialMessage (log.getSpecialMessage))
    (setv anyType (log.getObject))
    (setv functionName (log.getFunctionName))
    (setv exception (log.getThrowable))
    (self.put specialMessage anyType functionName exception)
    None)
  (defn putF [self #^ str specialMessage #^ object anyType #^ str functionName]
    None)
  (defn putFS [self #^ str specialMessage #^ str className #^ str functionName]
    None)
  (defn put [self #^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import org.allbinary.logic.communication.log.XmlRpcRemoteLogClient [XmlRpcRemoteLogClient])
    (import org.apache.xmlrpc.XmlRpcException [XmlRpcException])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.canvas.SpecialMessageUtil [SpecialMessageUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (when (is-not exception None)
      (when (= (java_compare_to (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type exception))) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name XmlRpcException))) 0)
        (return))
      (when (= (java_compare_to (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type exception))) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name IOException))) 0)
        (return))
      (when (or self.isFirstException (java_predicate self.timeDelayHelper "isTimeTNT"))
        (setv className (. (CommonStrings.getInstance) EMPTY))
        (setv self.isFirstException False)
        (when (and (is-not anyType None) (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) None))
          (setv className (java_new_string (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))
        (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
        (try
          (print "Eeeek")
          (when (is self.abeClientInformation None)
            (raise (RuntimeError)))
          (setv hashtable (self.abeClientInformation.toHashtable))
          (self.stringBuffer.delete 0 (self.stringBuffer.length))
          (self.stringBuffer.append message)
          (self.stringBuffer.append (. (CommonSeps.getInstance) SPACE))
          (self.stringBuffer.append (. (SpecialMessageUtil.getInstance) (get)))
          (hashtable.put self.MESSAGE (str self.stringBuffer))
          (. (XmlRpcRemoteLogClient self.abeClientInformation) (get hashtable))
          (except [e BaseException]
            (print "Exception")
            (traceback.print_exception e)))))
    None))

; from java.io.IOException import IOException
; from org.apache.xmlrpc.XmlRpcException import XmlRpcException
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.canvas.SpecialMessageUtil import SpecialMessageUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _LogUtil_instance []
  (return (LogUtil)))

(lazy_static LogUtil "instance" _LogUtil_instance)

