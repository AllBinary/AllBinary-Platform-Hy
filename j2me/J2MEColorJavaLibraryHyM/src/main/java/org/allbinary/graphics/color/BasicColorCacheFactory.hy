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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicColorCacheFactory []
  (setv #^ BasicColorCacheFactory instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv self.lockObject (object))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn [staticmethod] getInstance []
    (return BasicColorCacheFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn add [self #^ BasicColor basicDefaultColor]
    (self.hashtable.put (int (int basicDefaultColor)) basicDefaultColor)
    None)
  (defn getAndOrCreate [self #^ int integer]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (with [(java_monitor self.lockObject)]
      (setv basicColor (self.hashtable.get integer))
      (when (is basicColor None)
        (setv basicColor (. (BasicColorFactory.getInstance) (createInstance (int integer))))
        (self.hashtable.put integer basicColor))
      (return basicColor))
    None))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _BasicColorCacheFactory_instance []
  (return (BasicColorCacheFactory)))

(lazy_static BasicColorCacheFactory "instance" _BasicColorCacheFactory_instance)

