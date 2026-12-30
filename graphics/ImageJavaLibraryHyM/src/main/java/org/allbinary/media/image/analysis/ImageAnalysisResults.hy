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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageAnalysisResults []
  (defn _init_fields [self]
    (when (not-in "imageColorRangeResults" (vars self))
      (setv self.imageColorRangeResults None))
    (when (not-in "imageColorResults" (vars self))
      (setv self.imageColorResults None))
    (when (not-in "averageAmbientLevel" (vars self))
      (setv self.averageAmbientLevel 0.0))
    None)
  (defn __init__ [self]
    (import org.allbinary.media.image.analysis.ImageColorRangeResults [ImageColorRangeResults])
    (import org.allbinary.media.image.analysis.ImageColorResults [ImageColorResults])
    (__class__._init_fields self)
    (setv self.imageColorRangeResults (ImageColorRangeResults))
    (setv self.imageColorResults (ImageColorResults))
    None)
  (defn getImageColorRangeResults [self]
    (return self.imageColorRangeResults))
  (defn setImageColorRangeResults [self #^ ImageColorRangeResults imageColorRangeResults]
    (setv self.imageColorRangeResults imageColorRangeResults)
    None)
  (defn getAverageAmbientLevel [self]
    (return self.averageAmbientLevel))
  (defn setAverageAmbientLevel [self #^ float averageAmbientLevel]
    (setv self.averageAmbientLevel averageAmbientLevel)
    None)
  (defn getImageColorResults [self]
    (return self.imageColorResults))
  (defn setImageColorResults [self #^ ImageColorResults imageColorResults]
    (setv self.imageColorResults imageColorResults)
    None))


