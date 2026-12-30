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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CommonButtons []
  (setv #^ CommonButtons instance None)
  (defn _init_fields [self]
    (when (not-in "STANDARD_BUTTON_SIZE" (vars self))
      (setv self.STANDARD_BUTTON_SIZE 0))
    (when (not-in "NORMAL_BUTTON" (vars self))
      (setv self.NORMAL_BUTTON None))
    (when (not-in "LARGE_BUTTON" (vars self))
      (setv self.LARGE_BUTTON None))
    None)
  (defn [staticmethod] getInstance []
    (return CommonButtons.instance))
  (defn __init__ [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (__class__._init_fields self)
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv commonButtonSize 128)
    (while (> commonButtonSize 64)
      (setv totalColumns (java_divide (displayInfo.getLastWidth) commonButtonSize))
      (setv totalRows (java_divide (displayInfo.getLastHeight) commonButtonSize))
      (setv max totalColumns)
      (when (> totalRows max)
        (setv max totalRows))
      (when (> max 9)
        (break))
      (setv commonButtonSize (>> (int commonButtonSize) (& (int 1) 31))))
    (setv self.STANDARD_BUTTON_SIZE commonButtonSize)
    (setv self.NORMAL_BUTTON (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) self.STANDARD_BUTTON_SIZE self.STANDARD_BUTTON_SIZE))
    (setv self.LARGE_BUTTON (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) (- (% (+ (<< self.STANDARD_BUTTON_SIZE (& 1 31)) 0x80000000) 0x100000000) 0x80000000) (- (% (+ (<< self.STANDARD_BUTTON_SIZE (& 1 31)) 0x80000000) 0x100000000) 0x80000000)))
    None))

; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
(defn _CommonButtons_instance []
  (return (CommonButtons)))

(lazy_static CommonButtons "instance" _CommonButtons_instance)

