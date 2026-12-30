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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.input.automation.module.game.MeteredGameObjectInterface [MeteredGameObjectInterface])
(defclass MeteredGameObject [MeteredGameObjectInterface]
  (defn _init_fields [self]
    (when (not-in "ratios" (vars self))
      (setv self.ratios None))
    (setv self.good False)
    (setv self.dropping False)
    (when (not-in "minX" (vars self))
      (setv self.minX None))
    (when (not-in "maxX" (vars self))
      (setv self.maxX None))
    (when (not-in "y" (vars self))
      (setv self.y None))
    (when (not-in "size" (vars self))
      (setv self.size None))
    (setv self.RATIOS_LABEL "Ratios: ")
    (setv self.IS_GOOD_LABEL "isGood: ")
    (setv self.IS_DROPPPING_LABEL "isDropping: ")
    None)
  (defn __init__ [self #^ (get list BufferedImage) bufferedImage #^ int minX #^ int maxX #^ int y]
    (import org.allbinary.input.automation.module.game.GraphicsAnalysisUtil [GraphicsAnalysisUtil])
    (__class__._init_fields self)
    (self.setRatios (* [None] (len bufferedImage)))
    (self.setMinX minX)
    (self.setMaxX maxX)
    (self.setY y)
    (self.setSize (if (and (<= (setx _jw (- maxX minX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (for [index (range 0 (len bufferedImage))]
      (setv nominator (GraphicsAnalysisUtil.getNominator (get bufferedImage index) (self.getMinX) (self.getMaxX) (self.getY)))
      (. (self.getRatios) (__setitem__ index (float (java_fdiv nominator (float (self.getSize)))))))
    (if (> (float (get (self.getRatios) (- (len bufferedImage) 1))) 0.93)
      (self.setGood True)
      (self.setGood False))
    (if (< (float (get (self.getRatios) (- (len bufferedImage) 1))) (float (get (self.getRatios) 0)))
      (self.setDropping True)
      (self.setDropping False))
    None)
  (defn isGood [self]
    (return self.good))
  (defn setGood [self #^ bool good]
    (setv self.good good)
    None)
  (defn isDropping [self]
    (return self.dropping))
  (defn setDropping [self #^ bool dropping]
    (setv self.dropping dropping)
    None)
  (defn getRatios [self]
    (return self.ratios))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append self.RATIOS_LABEL)
    (setv index 0)
    (while (< index (len (self.getRatios)))
      (stringBuffer.append (str (get (self.getRatios) index)))
      (when (< index (if (and (<= (setx _jw (- (len (self.getRatios)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (stringBuffer.append commonSeps.COMMA_SEP))
      (+= index 1))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append self.IS_GOOD_LABEL)
    (stringBuffer.appendboolean (java_predicate self "isGood"))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append self.IS_DROPPPING_LABEL)
    (stringBuffer.appendboolean (java_predicate self "isDropping"))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn setRatios [self #^ (get list float) ratios]
    (setv self.ratios ratios)
    None)
  (defn getMinX [self]
    (return self.minX))
  (defn setMinX [self #^ int minX]
    (setv self.minX minX)
    None)
  (defn getMaxX [self]
    (return self.maxX))
  (defn setMaxX [self #^ int maxX]
    (setv self.maxX maxX)
    None)
  (defn getY [self]
    (return self.y))
  (defn setY [self #^ int y]
    (setv self.y y)
    None)
  (defn getSize [self]
    (return self.size))
  (defn setSize [self #^ int size]
    (setv self.size size)
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

