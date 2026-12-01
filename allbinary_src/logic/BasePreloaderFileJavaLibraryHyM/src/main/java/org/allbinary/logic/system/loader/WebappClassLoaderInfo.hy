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
(import threading)
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WebappClassLoaderInfo []
  (setv #^ object classLoader None)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] setLoader [classLoader]
    (with [WebappClassLoaderInfo._lock]
      (return (WebappClassLoaderInfo._setLoader_unlocked classLoader)))
    None)
  (defn [staticmethod] _setLoader_unlocked [classLoader]
    (setv WebappClassLoaderInfo.classLoader classLoader)
    None)
  (defn [staticmethod] getLoader []
    (with [WebappClassLoaderInfo._lock]
      (return (WebappClassLoaderInfo._getLoader_unlocked)))
    None)
  (defn [staticmethod] _getLoader_unlocked []
    (return WebappClassLoaderInfo.classLoader)))

; from org.allbinary.logic.NullUtil import NullUtil
(defn _WebappClassLoaderInfo_classLoader []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static WebappClassLoaderInfo "classLoader" _WebappClassLoaderInfo_classLoader)

