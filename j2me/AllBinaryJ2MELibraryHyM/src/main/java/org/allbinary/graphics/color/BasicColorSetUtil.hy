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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicColorSetUtil []
  (setv #^ BasicColorSetUtil instance None)
  (defn [staticmethod] getInstance []
    (return BasicColorSetUtil.instance))
  (defn __init__ [self]
    None)
  (defn setBasicColorP [self #^ Graphics graphics #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor (int basicColor))
    None)
  (defn setBasicColorP3 [self #^ Graphics graphics #^ BasicColor basicColor #^ int value]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor value)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
(defn _BasicColorSetUtil_instance []
  (return (BasicColorSetUtil)))

(lazy_static BasicColorSetUtil "instance" _BasicColorSetUtil_instance)

