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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicDecimal []
  (setv #^ BasicDecimal ZERO_BIGDECIMAL None)
  (defn _init_fields [self]
    (when (not-in "units" (vars self))
      (setv self.units 0))
    (when (not-in "scaled" (vars self))
      (setv self.scaled 0))
    (setv self.factor (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_FACTOR))
    (setv self.factorValue (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_VALUE))
    None)
  (defn [staticmethod] createBigDecimal [bigDecimal]
    (return (BasicDecimal (bigDecimal.getUnscaled))))
  (defn __init__ [self units]
    (__class__._init_fields self)
    (setv self.units units)
    (self.updateScaled)
    None)
  (defn setint [self value]
    (setv self.units value)
    (self.updateScaled)
    None)
  (defn setlong [self value]
    (setv self.units value)
    (self.updateScaled)
    None)
  (defn set [self bigDecimal]
    (setv self.units (bigDecimal.getUnscaled))
    (self.updateScaled)
    None)
  (defn addint [self value]
    (setv self.units (+ self.units value))
    (self.updateScaled)
    None)
  (defn addlong [self value]
    (setv self.units (+ self.units value))
    (self.updateScaled)
    None)
  (defn add [self bigDecimal]
    (setv self.units (+ self.units (bigDecimal.getUnscaled)))
    (self.updateScaled)
    None)
  (defn subtractint [self value]
    (setv self.units (- self.units value))
    (self.updateScaled)
    None)
  (defn subtractlong [self value]
    (setv self.units (- self.units value))
    (self.updateScaled)
    None)
  (defn subtract [self bigDecimal]
    (setv self.units (- self.units (bigDecimal.getUnscaled)))
    (self.updateScaled)
    None)
  (defn multiplyint [self value]
    (setv self.units (* self.units value))
    (self.updateScaled)
    None)
  (defn multiplylong [self value]
    (setv self.units (* self.units value))
    (self.updateScaled)
    None)
  (defn multiply [self bigDecimal]
    (setv self.units (* self.units (bigDecimal.getUnscaled)))
    (self.updateScaled)
    None)
  (defn divideint [self value]
    (setv self.units (int (/ self.units value)))
    (self.updateScaled)
    None)
  (defn dividelong [self value]
    (setv self.units (int (/ self.units value)))
    (self.updateScaled)
    None)
  (defn divide [self bigDecimal]
    (setv self.units (java_divide self.units (bigDecimal.getUnscaled)))
    (self.updateScaled)
    None)
  (defn getUnscaled [self]
    (return self.units))
  (defn updateScaled [self]
    (setv self.scaled (int (/ self.units self.factorValue)))
    None)
  (defn getScaled [self]
    (return self.scaled))
  (defn toString [self]
    (return (str self.units)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getScaledFactor [self]
    (return self.factor))
  (defn getScaledFactorValue [self]
    (return self.factorValue)))

(import org.allbinary.logic.math.ScaleFactorFactory [ScaleFactorFactory])
(defn _BasicDecimal_ZERO_BIGDECIMAL []
  (return (BasicDecimal 0)))

(lazy_static BasicDecimal "ZERO_BIGDECIMAL" _BasicDecimal_ZERO_BIGDECIMAL)

