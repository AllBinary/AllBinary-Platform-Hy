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
; package org.allbinary.logic.system.loader
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WebappClassLoaderInfo []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ object classLoader None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] setLoader [#^ ClassLoader classLoader]
    (with [(java_monitor WebappClassLoaderInfo.CLASS_LOCK_OBJECT)]
      (setv WebappClassLoaderInfo.classLoader classLoader))
    None)
  (defn [staticmethod] getLoader []
    (with [(java_monitor WebappClassLoaderInfo.CLASS_LOCK_OBJECT)]
      (return WebappClassLoaderInfo.classLoader))
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.thread.SynchObject import SynchObject
(defn _WebappClassLoaderInfo_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static WebappClassLoaderInfo "CLASS_LOCK_OBJECT" _WebappClassLoaderInfo_CLASS_LOCK_OBJECT)
(defn _WebappClassLoaderInfo_classLoader []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static WebappClassLoaderInfo "classLoader" _WebappClassLoaderInfo_classLoader)

