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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass BaseCircularPool []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.lockObject (object))
    (setv self.circularIndexUtil CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL)
    (setv self.OBJECT_ARRAY (. (NullUtil.getInstance) NULL_OBJECT_ARRAY))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getNextInstance [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (with [(java_monitor self.lockObject)]
      (setv anyType (get self.OBJECT_ARRAY (self.circularIndexUtil.getIndex)))
      (self.circularIndexUtil.next)
      (return anyType))
    None)
  (defn init [self #^ AllBinaryObjectFactoryInterface allBinaryObjectFactoryInterface]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.circularIndexUtil.setIndex 0)
    (setv size (self.circularIndexUtil.getSize))
    (for [index (range 0 size)]
      (self.OBJECT_ARRAY.__setitem__ index (allBinaryObjectFactoryInterface.getInstance)))
    None)
  (defn getInstance [self #^ int index]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (get self.OBJECT_ARRAY index))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty

