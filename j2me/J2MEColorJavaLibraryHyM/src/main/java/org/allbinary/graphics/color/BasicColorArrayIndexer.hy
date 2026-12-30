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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicColorArrayIndexer []
  (defn _init_fields [self]
    (when (not-in "basicColorArray" (vars self))
      (setv self.basicColorArray None))
    (when (not-in "circularIndexUtil" (vars self))
      (setv self.circularIndexUtil None))
    None)
  (defn __init__ [self #^ (get list BasicColor) basicColorArray]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.basicColorArray basicColorArray)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance (len self.basicColorArray)))
    None)
  (defn next [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.circularIndexUtil.next)
    None)
  (defn get [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (get self.basicColorArray (self.circularIndexUtil.getIndex))))
  (defn getBasicColorArray [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.basicColorArray)))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor

