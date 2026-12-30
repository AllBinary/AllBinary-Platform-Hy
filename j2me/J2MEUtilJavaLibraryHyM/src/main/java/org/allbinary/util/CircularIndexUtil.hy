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
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CircularIndexUtil []
  (setv #^ CircularIndexUtil NULL_CIRCULAR_INDEX_UTIL None)
  (defn _init_fields [self]
    (setv self.index 0)
    (setv self.lastIndex 0)
    (setv self.size 0)
    None)
  (defn __init__ [self #^ int index #^ int size]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (self.setSize size)
    (self.setIndex index)
    None)
  (defn next [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (>= self.index self.lastIndex)
      (setv self.index 0)
      (setv self.index (if (!= self.index 2147483647) (+ self.index 1) (- 2147483648))))
    (return self.index))
  (defn previous [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (< self.index 1)
      (setv self.index self.lastIndex)
      (setv self.index (if (!= self.index (- 2147483648)) (- self.index 1) 2147483647)))
    (return self.index))
  (defn setIndex [self #^ int index]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (> index self.lastIndex)
      (return))
    (setv self.index index)
    None)
  (defn getIndex [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.index))
  (defn [staticmethod] createInstance [#^ int max]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (CircularIndexUtil 0 max)))
  (defn [staticmethod] createInstanceAt [#^ int index #^ int max]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (CircularIndexUtil index max)))
  (defn setSize [self #^ int size]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv self.size size)
    (setv self.lastIndex (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.index 0)
    None)
  (defn getSize [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.size))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (str (. (StringMaker) (append (. (CommonLabels.getInstance) INDEX_LABEL)) (appendint self.index) (append "lastIndex: ") (appendint self.lastIndex) (append "size: ") (appendint self.size)))))
  (defn __str__ [self]
    (return (self.toString))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty
(defn _CircularIndexUtil_NULL_CIRCULAR_INDEX_UTIL []
  (return (CircularIndexUtil 0 0)))

(lazy_static CircularIndexUtil "NULL_CIRCULAR_INDEX_UTIL" _CircularIndexUtil_NULL_CIRCULAR_INDEX_UTIL)

