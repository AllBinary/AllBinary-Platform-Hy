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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(defclass LoggingInitInfo []
  (setv #^ BasicArrayList logConfigInfoList None)
  (setv #^ bool hasRead False)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] write []
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._write_unlocked)))
    None)
  (defn [staticmethod] _write_unlocked []
    (try
      (setv LoggingInitInfo.hasRead False)
      (except [e Exception]
        (raise e)))
    None)
  (defn [staticmethod] read []
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._read_unlocked)))
    None)
  (defn [staticmethod] _read_unlocked []
    (try
      None
      (except [e Exception]
        (raise e)))
    None)
  (defn [staticmethod] setHasRead [value]
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._setHasRead_unlocked value)))
    None)
  (defn [staticmethod] _setHasRead_unlocked [value]
    (setv LoggingInitInfo.hasRead value)
    None)
  (defn [staticmethod] updateIfNeeded []
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._updateIfNeeded_unlocked)))
    None)
  (defn [staticmethod] _updateIfNeeded_unlocked []
    (when (not LoggingInitInfo.hasRead)
      (LoggingInitInfo.read)
      (setv LoggingInitInfo.hasRead True)
      (when (is LoggingInitInfo.logConfigInfoList None)
        (raise (Exception "Read Failed"))))
    None)
  (defn isValid [self]
    (try
      (return True)
      (except [e Exception]
        (return False)))
    None)
  (defn [staticmethod] set [logConfigInfoList]
    (with [LoggingInitInfo._lock]
      (return (LoggingInitInfo._set_unlocked logConfigInfoList)))
    None)
  (defn [staticmethod] _set_unlocked [logConfigInfoList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv LoggingInitInfo.logConfigInfoList logConfigInfoList)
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

