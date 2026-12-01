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
; package org.allbinary.business.init
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InitInfo []
  (setv #^ InitInfo instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (setv self.TESTING "TESTING")
    (setv self.MAINPATH "MAINPATH")
    (setv self.TESTHTMLPATH "TESTHTMLPATH")
    (setv self.testing None)
    (setv self.mainPath None)
    (setv self.testHtmlPath None)
    (setv self.hasRead False)
    None)
  (defn [staticmethod] getInstance []
    (return InitInfo.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn set_j0 [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_set_j0_unlocked") (__get__ self __class__)))))
    None)
  (defn _set_j0_unlocked [self]
    (import org.allbinary.business.init.InitInfoEntity [InitInfoEntity])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv initInfoEntity (InitInfoEntity))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
        (PreLogUtil.put "created entity" "InitInfo" "set()"))
      (if (not (initInfoEntity.is_))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
            (PreLogUtil.put "adding" "InitInfo" "set()"))
          (initInfoEntity.add))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
            (PreLogUtil.put "update" "InitInfo" "set()"))
          (initInfoEntity.update)))
      (setv self.hasRead False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE "error" "InitInfo" "set()" e))))
    None)
  (defn set_j1 [self hashMap]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_set_j1_unlocked") (__get__ self __class__)) hashMap)))
    None)
  (defn _set_j1_unlocked [self hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (setv self.testing (hashMap.get self.TESTING))
      (setv self.mainPath (AbPath (hashMap.get self.MAINPATH) (. (StringUtil.getInstance) EMPTY_STRING)))
      (setv self.testHtmlPath (AbPath (hashMap.get self.TESTHTMLPATH) (. (StringUtil.getInstance) EMPTY_STRING)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE "error" "InitInfo" "set()" e))))
    None)
  (defn set [self #* args]
    (setv implementation (__class__.__dict__.get (+ "set_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (set #* args))))
  (defn get [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_get_unlocked") (__get__ self __class__)))))
    None)
  (defn _get_unlocked [self]
    (import org.allbinary.business.init.InitInfoEntity [InitInfoEntity])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv self.testing None)
      (setv self.mainPath None)
      (setv self.testHtmlPath None)
      (setv initInfoEntity (InitInfoEntity))
      (initInfoEntity.get)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE "error" "InitInfo" "set()" e))
        (return)))
    None)
  (defn setHasRead [self value]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setHasRead_unlocked") (__get__ self __class__)) value)))
    None)
  (defn _setHasRead_unlocked [self value]
    (setv self.hasRead value)
    None)
  (defn updateIfNeeded [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_updateIfNeeded_unlocked") (__get__ self __class__)))))
    None)
  (defn _updateIfNeeded_unlocked [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (not self.hasRead)
        (setv self.hasRead True)
        (self.get))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE "error" "InitInfo" "updateIfNeeded()" e))
        (return)))
    None)
  (defn isTesting [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
    (try
      (self.updateIfNeeded)
      (return (. (BooleanUtil.getInstance) (getFromString self.testing)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE "error" "InitInfo" "updateIfNeeded()" e))
        (return False)))
    None)
  (defn getTesting [self]
    (self.updateIfNeeded)
    (return self.testing))
  (defn getTestHtmlPath [self]
    (self.updateIfNeeded)
    (if (is-not self.testHtmlPath None)
      (return (str self.testHtmlPath))
      (return None))
    None)
  (defn getMainPath [self]
    (self.updateIfNeeded)
    (if (is-not self.mainPath None)
      (return (str self.mainPath))
      (return None))
    None)
  (defn setTesting [self value]
    (setv self.testing value)
    None)
  (defn setTestHtmlPath [self value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv self.testHtmlPath value)
    None)
  (defn setMainPath [self value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv self.mainPath value)
    None)
  (defn isMainPathValid [self abPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return True))
  (defn isTestHtmlPathValid [self abPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return True))
  (defn isTestingValid [self testing]
    (import org.allbinary.logic.java.bool.BooleanUtil [BooleanUtil])
    (return (. (BooleanUtil.getInstance) (isStringBoolean testing))))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put self.TESTING (self.getTesting))
    (hashMap.put self.MAINPATH (self.getMainPath))
    (hashMap.put self.TESTHTMLPATH (self.getTestHtmlPath))
    (return hashMap)))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.java.bool.BooleanUtil import BooleanUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _InitInfo_instance []
  (return (InitInfo)))

(lazy_static InitInfo "instance" _InitInfo_instance)

