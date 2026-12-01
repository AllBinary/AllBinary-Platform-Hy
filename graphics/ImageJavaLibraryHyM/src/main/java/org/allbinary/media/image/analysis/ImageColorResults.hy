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
(defclass ImageColorResults []
  (defn _init_fields [self]
    (when (not-in "colorRange" (vars self))
      (setv self.colorRange None))
    (when (not-in "colorAverage" (vars self))
      (setv self.colorAverage None))
    None)
  (defn __init__ [self]
    (import org.allbinary.media.image.analysis.ColorRange [ColorRange])
    (import org.allbinary.media.image.analysis.ColorAverage [ColorAverage])
    (__class__._init_fields self)
    (self.setColorRange (ColorRange))
    (. (self.getColorRange) (setMaxRed (- 1)))
    (. (self.getColorRange) (setMaxGreen (- 1)))
    (. (self.getColorRange) (setMaxBlue (- 1)))
    (. (self.getColorRange) (setMinRed 256))
    (. (self.getColorRange) (setMinGreen 256))
    (. (self.getColorRange) (setMinBlue 256))
    (self.setColorAverage (ColorAverage))
    None)
  (defn getColorRange [self]
    (return self.colorRange))
  (defn setColorRange [self colorRange]
    (setv self.colorRange colorRange)
    None)
  (defn getColorAverage [self]
    (return self.colorAverage))
  (defn setColorAverage [self colorAverage]
    (setv self.colorAverage colorAverage)
    None))


