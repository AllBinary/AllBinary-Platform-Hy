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
(defclass Log []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (setv self.logFormatUtil (LogFormatUtil.getInstance))
    (when (not-in "specialMessage" (vars self))
      (setv self.specialMessage None))
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    (when (not-in "functionName" (vars self))
      (setv self.functionName None))
    (when (not-in "exception" (vars self))
      (setv self.exception None))
    None)
  (defn __init__ [self #^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (__class__._init_fields self)
    (setv self.specialMessage specialMessage)
    (setv self.anyType anyType)
    (setv self.functionName functionName)
    (setv self.exception exception)
    None)
  (defn getSpecialMessage [self]
    (return self.specialMessage))
  (defn getObject [self]
    (return self.anyType))
  (defn getFunctionName [self]
    (return self.functionName))
  (defn getThrowable [self]
    (return self.exception))
  (defn toString [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv className (. (CommonStrings.getInstance) EMPTY))
    (setv clazz (type self.anyType))
    (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz)) None)
      (setv className (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name clazz))))
    (return (self.logFormatUtil.get className self.functionName self.specialMessage self.exception)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogFormatUtil import LogFormatUtil

