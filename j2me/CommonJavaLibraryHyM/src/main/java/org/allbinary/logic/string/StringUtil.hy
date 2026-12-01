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
  (defn getNonNull [self string]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return string))
  (defn getArrayInstance [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.stringArray))
  (defn count [self string aChar]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv count 0)
    (setv size (len string))
    (for [index (range 0 size)]
      (when (= (get string index) aChar)
        (+= count 1)))
    (return count))
  (defn toString [self anyType]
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

