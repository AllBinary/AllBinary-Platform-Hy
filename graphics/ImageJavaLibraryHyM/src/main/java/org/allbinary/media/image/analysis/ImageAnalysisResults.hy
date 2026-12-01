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
  (defn setImageColorRangeResults [self imageColorRangeResults]
    (setv self.imageColorRangeResults imageColorRangeResults)
    None)
  (defn getAverageAmbientLevel [self]
    (return self.averageAmbientLevel))
  (defn setAverageAmbientLevel [self averageAmbientLevel]
    (setv self.averageAmbientLevel averageAmbientLevel)
    None)
  (defn getImageColorResults [self]
    (return self.imageColorResults))
  (defn setImageColorResults [self imageColorResults]
    (setv self.imageColorResults imageColorResults)
    None))


