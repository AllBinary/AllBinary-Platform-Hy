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
(import org.allbinary.media.image.analysis.ColorRangeInterface [ColorRangeInterface])
(defclass ColorRange [ColorRangeInterface]
  (defn _init_fields [self]
    (when (not-in "minRed" (vars self))
      (setv self.minRed 0))
    (when (not-in "maxRed" (vars self))
      (setv self.maxRed 0))
    (when (not-in "minGreen" (vars self))
      (setv self.minGreen 0))
    (when (not-in "maxGreen" (vars self))
      (setv self.maxGreen 0))
    (when (not-in "minBlue" (vars self))
      (setv self.minBlue 0))
    (when (not-in "maxBlue" (vars self))
      (setv self.maxBlue 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (setv self.minRed 0)
    (setv self.maxRed 0)
    (setv self.minGreen 0)
    (setv self.maxGreen 0)
    (setv self.minBlue 0)
    (setv self.maxBlue 0)
    None)
  (defn getMinRed [self]
    (return self.minRed))
  (defn setMinRed [self minRed]
    (setv self.minRed minRed)
    None)
  (defn getMaxRed [self]
    (return self.maxRed))
  (defn setMaxRed [self maxRed]
    (setv self.maxRed maxRed)
    None)
  (defn getMinGreen [self]
    (return self.minGreen))
  (defn setMinGreen [self minGreen]
    (setv self.minGreen minGreen)
    None)
  (defn getMaxGreen [self]
    (return self.maxGreen))
  (defn setMaxGreen [self maxGreen]
    (setv self.maxGreen maxGreen)
    None)
  (defn getMinBlue [self]
    (return self.minBlue))
  (defn setMinBlue [self minBlue]
    (setv self.minBlue minBlue)
    None)
  (defn getMaxBlue [self]
    (return self.maxBlue))
  (defn setMaxBlue [self maxBlue]
    (setv self.maxBlue maxBlue)
    None)
  (defn isInRange [self color]
    (if (and (>= (color.getRed) (self.getMinRed)) (<= (color.getRed) (self.getMaxRed)) (>= (color.getGreen) (self.getMinGreen)) (<= (color.getGreen) (self.getMaxGreen)) (>= (color.getBlue) (self.getMinBlue)) (<= (color.getBlue) (self.getMaxBlue)))
      (return True)
      (return False))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "getMinRed(): ")
    (stringBuffer.appendint (self.getMinRed))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "getMaxRed(): ")
    (stringBuffer.appendint (self.getMaxRed))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "getMinGreen(): ")
    (stringBuffer.appendint (self.getMinGreen))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "getMaxGreen(): ")
    (stringBuffer.appendint (self.getMaxGreen))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "getMinBlue(): ")
    (stringBuffer.appendint (self.getMinGreen))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append "getMaxBlue(): ")
    (stringBuffer.appendint (self.getMaxBlue))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.awt.Color import Color
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

