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
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(import threading)
(defclass BaseCircularPool []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.circularIndexUtil CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL)
    (setv self.OBJECT_ARRAY (. (NullUtil.getInstance) NULL_OBJECT_ARRAY))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getNextInstance [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getNextInstance_unlocked") (__get__ self __class__)))))
    None)
  (defn _getNextInstance_unlocked [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv anyType (get self.OBJECT_ARRAY (self.circularIndexUtil.getIndex)))
    (self.circularIndexUtil.next)
    (return anyType))
  (defn init [self allBinaryObjectFactoryInterface]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.circularIndexUtil.setIndex 0)
    (setv size (self.circularIndexUtil.getSize))
    (for [index (range 0 size)]
      (setv (get self.OBJECT_ARRAY index) (allBinaryObjectFactoryInterface.getInstance)))
    None)
  (defn getInstance [self index]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (get self.OBJECT_ARRAY index))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty

