; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import math)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ColorUtil []
  (setv #^ ColorUtil instance None)
  (defn [staticmethod] getInstance []
    (return ColorUtil.instance))
  (defn isGreyishOrWhiteLike [self #^ Color color]
    (when (or (> (abs (- (color.getRed) (color.getGreen))) 20) (> (abs (- (color.getRed) (color.getBlue))) 20) (> (abs (- (color.getGreen) (color.getBlue))) 20))
      (return False))
    (return True))
  (defn isDark [self #^ Color color]
    (when (and (< (color.getRed) 0x77) (< (color.getRed) 0x77) (< (color.getRed) 0x77))
      (return True))
    (return False)))

; from java.awt.Color import Color
(defn _ColorUtil_instance []
  (return (ColorUtil)))

(lazy_static ColorUtil "instance" _ColorUtil_instance)

