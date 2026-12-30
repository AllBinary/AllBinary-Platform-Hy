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
; package org.allbinary.input.automation.module.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass GraphicsAnalysisUtil []
  (setv #^ int MAX 122)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getNominator [#^ BufferedImage bufferedImage #^ int min_x #^ int max_x #^ int y]
    (import org.allbinary.graphics.color.ColorCacheFactory [ColorCacheFactory])
    (import org.allbinary.graphics.color.ColorCacheable [ColorCacheable])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (for [index (range (int max_x) (int min_x) (- 1))]
      (setv colorInteger (int (bufferedImage.getRGB index (int y))))
      (setv automaticCacheInterface (ColorCacheFactory.getInstance))
      (setv colorCacheable (automaticCacheInterface.get colorInteger))
      (setv color (colorCacheable.getColor))
      (if (and (< (color.getRed) GraphicsAnalysisUtil.MAX) (< (color.getGreen) GraphicsAnalysisUtil.MAX) (< (color.getBlue) GraphicsAnalysisUtil.MAX))
        None
        (return (float (if (and (<= (setx _jw (- index (int min_x))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
    (return 0.0)))

; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.graphics.color.ColorCacheFactory import ColorCacheFactory
; from org.allbinary.graphics.color.ColorCacheable import ColorCacheable
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface

