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
; package org.allbinary.logic.util.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AllBinaryEventObject []
  (setv #^ AllBinaryEventObject NULL_EVENT None)
  (defn _init_fields [self]
    (when (not-in "source" (vars self))
      (setv self.source None))
    None)
  (defn __init__ [self #^ object anyType]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.source anyType)
    None)
  (defn getSource [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.source))
  (defn setSource [self #^ object source]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv self.source source)
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.NullUtil import NullUtil
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty
(defn _AllBinaryEventObject_NULL_EVENT []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (AllBinaryEventObject (. (NullUtil.getInstance) NULL_OBJECT))))

(lazy_static AllBinaryEventObject "NULL_EVENT" _AllBinaryEventObject_NULL_EVENT)

