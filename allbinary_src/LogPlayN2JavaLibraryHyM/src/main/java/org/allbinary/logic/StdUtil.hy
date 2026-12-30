; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.logic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass StdUtil []
  (setv #^ StdUtil instance None)
  (defn _init_fields [self]
    (setv self.EMPTY_VECTOR (self.createVector))
    (setv self.NULL_TABLE (self.createHashtable))
    (setv self.NULL_MAP (self.createHashMap))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return StdUtil.instance))
  (defn createStack [self]
    (import org.allbinary.util.ABStack [ABStack])
    (return (ABStack)))
  (defn createVector [self]
    (import org.allbinary.util.ABVector [ABVector])
    (return (ABVector)))
  (defn createHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (ABHashtable)))
  (defn createHashMap [self]
    (import org.allbinary.util.ABHashMap [ABHashMap])
    (return (ABHashMap))))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsProperty import JsProperty
; from jsinterop.annotations.JsMethod import JsMethod
; from org.allbinary.util.ABHashMap import ABHashMap
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.ABStack import ABStack
; from org.allbinary.util.ABVector import ABVector
(defn _StdUtil_instance []
  (return (StdUtil)))

(lazy_static StdUtil "instance" _StdUtil_instance)

