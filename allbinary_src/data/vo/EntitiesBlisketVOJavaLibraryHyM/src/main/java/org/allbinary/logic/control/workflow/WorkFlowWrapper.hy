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
; package org.allbinary.logic.control.workflow
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.control.workflow.WorkFlowInterface [WorkFlowInterface])
(defclass WorkFlowWrapper [WorkFlowInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    None)
  (defn __init__ [self #^ object anyType]
    (__class__._init_fields self)
    (setv self.anyType anyType)
    None)
  (defn getWorkFlowObject [self]
    (return self.anyType))
  (defn getName [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type self.anyType))
      (setv method (helperClass.getMethod "getName" None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (setv error "Reflection Exception")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getName()" e))
        (raise (Exception error))))
    None)
  (defn getStoreName [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type self.anyType))
      (setv method (helperClass.getMethod "getStoreName" None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (setv error "Reflection Exception")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getStoreName()" e))
        (raise (Exception error))))
    None)
  (defn process [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv helperClass (type self.anyType))
      (setv method (helperClass.getMethod self.commonStrings.PROCESS None))
      (setv result (method.invoke self.anyType None))
      (return result)
      (except [e Exception]
        (setv error "Reflection Exception")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))
        (raise (Exception error))))
    None))

; from java.lang.reflect.Method import Method
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

