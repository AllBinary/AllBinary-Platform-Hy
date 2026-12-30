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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass BasicColor []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "value" (vars self))
      (setv self.value 0))
    (when (not-in "redComponent" (vars self))
      (setv self.redComponent 0.0))
    (when (not-in "greenComponent" (vars self))
      (setv self.greenComponent 0.0))
    (when (not-in "blueComponent" (vars self))
      (setv self.blueComponent 0.0))
    (when (not-in "alphaComponent" (vars self))
      (setv self.alphaComponent 0.0))
    (when (not-in "red" (vars self))
      (setv self.red 0))
    (when (not-in "green" (vars self))
      (setv self.green 0))
    (when (not-in "blue" (vars self))
      (setv self.blue 0))
    (when (not-in "alpha" (vars self))
      (setv self.alpha 0))
    None)
  (defn __init__ [self #^ int alphaValue #^ int value #^ str name]
    (import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.name name)
    (setv tempValue 0)
    (setv basicColorUtil (BasicColorUtil.getInstance))
    (if basicColorUtil.isAlpha
      (if basicColorUtil.ffOpaque
        (setv tempValue (| alphaValue value))
        (setv tempValue (| 0x00000000 value)))
      (setv tempValue value))
    (setv alphaInt (& (>> (int tempValue) (& (int 24) 31)) 255))
    (setv self.alpha (- (% (+ (int alphaInt) 32768) 65536) 32768))
    (setv self.alphaComponent (/ (float alphaInt) 255.0))
    (setv redInt (& (>> (int tempValue) (& (int 16) 31)) 255))
    (setv self.red (- (% (+ (int redInt) 32768) 65536) 32768))
    (setv self.redComponent (/ (float redInt) 255.0))
    (setv greenInt (& (>> (int tempValue) (& (int 8) 31)) 255))
    (setv self.green (- (% (+ (int greenInt) 32768) 65536) 32768))
    (setv self.greenComponent (/ (float greenInt) 255.0))
    (setv blueInt (& tempValue 255))
    (setv self.blue (- (% (+ (int blueInt) 32768) 65536) 32768))
    (setv self.blueComponent (/ (float blueInt) 255.0))
    (setv self.value tempValue)
    None)
  (defn intValue [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.value))
  (setv __int__ intValue)
  (defn toInt [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.value))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "BasicColor: ")
    (stringBuffer.append "Alpha: ")
    (stringBuffer.appendshort self.alpha)
    (stringBuffer.append " Red: ")
    (stringBuffer.appendshort self.red)
    (stringBuffer.append " Green: ")
    (stringBuffer.appendshort self.green)
    (stringBuffer.append " Blue: ")
    (stringBuffer.appendshort self.blue)
    (stringBuffer.append " Value: ")
    (stringBuffer.appendint self.value)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getName [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.name))
  (defn getRedComponent [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.redComponent))
  (defn getGreenComponent [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.greenComponent))
  (defn getBlueComponent [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.blueComponent))
  (defn getAlphaComponent [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.alphaComponent)))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.string.StringMaker import StringMaker
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty

