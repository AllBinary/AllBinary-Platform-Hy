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
; package org.allbinary.logic.communication.log.config
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LoggingInitInfo []
  (setv #^ object CLASS_LOCK_OBJECT None)
  (setv #^ BasicArrayList logConfigInfoList None)
  (setv #^ bool hasRead False)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] write []
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (try
        (setv LoggingInitInfo.hasRead False)
        (except [e Exception]
          (raise e))))
    None)
  (defn [staticmethod] read []
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (try
        None
        (except [e Exception]
          (raise e))))
    None)
  (defn [staticmethod] setHasRead [#^ bool value]
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (setv LoggingInitInfo.hasRead value))
    None)
  (defn [staticmethod] updateIfNeeded []
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (when (not LoggingInitInfo.hasRead)
        (LoggingInitInfo.read)
        (setv LoggingInitInfo.hasRead True)
        (when (is LoggingInitInfo.logConfigInfoList None)
          (raise (Exception "Read Failed")))))
    None)
  (defn isValid [self]
    (try
      (return True)
      (except [e Exception]
        (return False)))
    None)
  (defn [staticmethod] set [#^ BasicArrayList logConfigInfoList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor LoggingInitInfo.CLASS_LOCK_OBJECT)]
      (setv LoggingInitInfo.logConfigInfoList logConfigInfoList))
    None)
  (defn [staticmethod] get []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (LoggingInitInfo.updateIfNeeded)
    (return LoggingInitInfo.logConfigInfoList))
  (defn [staticmethod] getTypeList []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (LoggingInitInfo.updateIfNeeded)
    (setv allLogTypeVector (BasicArrayListD))
    (setv size (LoggingInitInfo.logConfigInfoList.size))
    (for [index (range 0 size)]
      (setv logConfigInfo (get LoggingInitInfo.logConfigInfoList.objectArray index))
      (setv logTypeVector (logConfigInfo.getTypeVector))
      (when (java_predicate logConfigInfo "isEnabled")
        (allLogTypeVector.addAllList logTypeVector)))
    (return allLogTypeVector))
  (defn getNumberOfLogConfigs [self]
    (return (LoggingInitInfo.logConfigInfoList.size)))
  (defn toString [self]
    (try
      (return None)
      (except [e Exception]
        (return "Error")))
    None)
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _LoggingInitInfo_CLASS_LOCK_OBJECT []
  (return (object)))

(lazy_static LoggingInitInfo "CLASS_LOCK_OBJECT" _LoggingInitInfo_CLASS_LOCK_OBJECT)

