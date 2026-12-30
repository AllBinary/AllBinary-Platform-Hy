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
; package org.allbinary.media.image.analysis
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageColorRangeResults []
  (defn _init_fields [self]
    (when (not-in "colorRangeInterface" (vars self))
      (setv self.colorRangeInterface None))
    (when (not-in "matchingPixelsChecked" (vars self))
      (setv self.matchingPixelsChecked 0))
    (when (not-in "totalPixelsChecked" (vars self))
      (setv self.totalPixelsChecked 0))
    None)
  (defn __init__ [self]
    (import org.allbinary.media.image.analysis.ColorRange [ColorRange])
    (__class__._init_fields self)
    (self.setColorRangeInterface (ColorRange))
    None)
  (defn getColorRangeInterface [self]
    (return self.colorRangeInterface))
  (defn setColorRangeInterface [self #^ ColorRangeInterface colorRangeInterface]
    (setv self.colorRangeInterface colorRangeInterface)
    None)
  (defn getMatchingPixelsChecked [self]
    (return self.matchingPixelsChecked))
  (defn setMatchingPixelsChecked [self #^ long matchingPixelsChecked]
    (setv self.matchingPixelsChecked matchingPixelsChecked)
    None)
  (defn addMatchingPixelsChecked [self]
    (setv self.matchingPixelsChecked (if (!= self.matchingPixelsChecked 9223372036854775807) (+ self.matchingPixelsChecked 1) (- 9223372036854775808)))
    None)
  (defn getTotalPixelsChecked [self]
    (return self.totalPixelsChecked))
  (defn addTotalPixelsChecked [self]
    (setv self.totalPixelsChecked (if (!= self.totalPixelsChecked 9223372036854775807) (+ self.totalPixelsChecked 1) (- 9223372036854775808)))
    None)
  (defn setTotalPixelsChecked [self #^ long totalPixelsChecked]
    (setv self.totalPixelsChecked totalPixelsChecked)
    None)
  (defn getPercent [self]
    (return (java_fdiv (float (self.getMatchingPixelsChecked)) (float (self.getTotalPixelsChecked))))))


