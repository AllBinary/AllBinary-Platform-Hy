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
; package org.allbinary.logic.string
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StringUtil []
  (setv #^ StringUtil instance None)
  (defn _init_fields [self]
    (setv self.INIT_STRING (str ""))
    (setv self.NULL_STRING "null")
    (setv self.EMPTY_STRING "")
    (setv self.ONE_EMPTY_STRING_ARRAY [self.EMPTY_STRING])
    (setv self.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS (lfor _ (range 0) (* [None] 0)))
    (setv self.stringArray (* [None] 0))
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return StringUtil.instance))
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    None)
  (defn getNonNull [self #^ str string]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return string))
  (defn getArrayInstance [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.stringArray))
  (defn count [self #^ str string #^ str aChar]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv count 0)
    (setv size (len string))
    (for [index (range 0 size)]
      (when (= (get string index) aChar)
        (setv count (if (!= count 2147483647) (+ count 1) (- 2147483648)))))
    (return count))
  (defn toString [self #^ object anyType]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (is-not anyType None)
      (return (str anyType))
      (return self.NULL_STRING))
    None))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty
(defn _StringUtil_instance []
  (return (StringUtil)))

(lazy_static StringUtil "instance" _StringUtil_instance)

