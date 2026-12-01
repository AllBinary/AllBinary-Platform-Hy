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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(defclass PrimitiveLongUtil []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "powerOfTen" (vars self))
      (setv self.powerOfTen 0))
    (when (not-in "maxValue" (vars self))
      (setv self.maxValue 0))
    (when (not-in "maxDigits" (vars self))
      (setv self.maxDigits 0))
    (when (not-in "charArray" (vars self))
      (setv self.charArray None))
    (when (not-in "currentTotalDigits" (vars self))
      (setv self.currentTotalDigits 0))
    (setv self.primitiveLongSingleton (PrimitiveLongSingleton.getInstance))
    None)
  (defn [staticmethod] createPowerOfTen [powerOfTen]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv primitiveLongUtil (PrimitiveLongUtil powerOfTen (. (NullUtil.getInstance) NULL_OBJECT)))
    (when (!= (% powerOfTen 10) 0)
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (logUtil.put commonStrings.EXCEPTION primitiveLongUtil commonStrings.CONSTRUCTOR (Exception "Max must be power of 10")))
    (return primitiveLongUtil))
  (defn __init__ [self powerOfTen unused]
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (__class__._init_fields self)
    (setv self.maxDigits (. (MathUtil.getInstance) (getTotalDigits powerOfTen)))
    (setv self.powerOfTen powerOfTen)
    (setv self.maxValue (- (* powerOfTen 10) 1))
    (setv self.charArray (* ["\x00"] self.maxDigits))
    None)
  (defn getCharArray [self value]
    (when (< value 10)
      (self.setCurrentTotalDigits 1)
      (return (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAYS value)))
    (when (> value self.maxValue)
      (self.setCurrentTotalDigits 3)
      (return self.primitiveLongSingleton.UNK))
    (setv index 0)
    (setv div self.powerOfTen)
    (setv lastValue 0)
    (while (>= div 1)
      (setv digit (int (/ (- value lastValue) div)))
      (when (and (>= digit 0) (< digit 10))
        (if (and (= digit 0) (= index 0))
          None
          (setv (get self.charArray (- (setx index (+ index 1)) 1)) (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAY digit)))
        (+= lastValue (* digit div)))
      (setv div (int (/ div 10))))
    (self.setCurrentTotalDigits index)
    (return self.charArray))
  (defn setCurrentTotalDigits [self currentTotalDigits]
    (setv self.currentTotalDigits currentTotalDigits)
    None)
  (defn getCurrentTotalDigits [self]
    (return self.currentTotalDigits))
  (defn getMaxDigits [self]
    (return self.maxDigits)))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.math.PrimitiveLongSingleton [PrimitiveLongSingleton])

