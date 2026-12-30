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
; package org.allbinary.graphics.font
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MyFontProcessor []
  (setv #^ MyFontProcessor instance None)
  (defn _init_fields [self]
    (setv self.fontLoaded False)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] defaultCharWidth [#^ Font font]
    (import javax.microedition.lcdui.Font [Font])
    (return (font.charWidth "C")))
  (defn [staticmethod] defaultStringWidth [#^ Font font #^ int size]
    (import javax.microedition.lcdui.Font [Font])
    (return (if (and (<= (setx _jw (* (MyFontProcessor.defaultCharWidth font) size)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn [staticmethod] getInstance []
    (return MyFontProcessor.instance))
  (defn isFontLoaded [self]
    (return self.fontLoaded))
  (defn setFontLoaded [self #^ bool fontLoaded]
    (setv self.fontLoaded fontLoaded)
    None)
  (defn process [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
(defn _MyFontProcessor_instance []
  (return (MyFontProcessor)))

(lazy_static MyFontProcessor "instance" _MyFontProcessor_instance)

