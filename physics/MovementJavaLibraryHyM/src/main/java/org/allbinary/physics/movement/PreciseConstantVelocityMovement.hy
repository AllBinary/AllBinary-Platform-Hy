; Generated Code Do Not Modify
; package org.allbinary.physics.movement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.physics.movement.BasicConstantVelocityMovement [BasicConstantVelocityMovement])
(defclass [java_inherited_overloads] PreciseConstantVelocityMovement [BasicConstantVelocityMovement]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "accumulatedX" 0))
    (. (vars self) (setdefault "accumulatedY" 0))
    (. (vars self) (setdefault "accumulatedZ" 0))
    (. (vars self) (setdefault "factorValue" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.ScaleFactorFactory [ScaleFactorFactory])
    (when (not-in "accumulatedX" (vars self))
      (setv self.accumulatedX 0))
    (when (not-in "accumulatedY" (vars self))
      (setv self.accumulatedY 0))
    (when (not-in "accumulatedZ" (vars self))
      (setv self.accumulatedZ 0))
    (setv self.factorValue (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_VALUE))
    None)
  (defn __init__ [self basicDecimal velocityProperties]
    (__class__._java_defaults self)
    (import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (. (super) (__init__ basicDecimal velocityProperties))
    (__class__._init_fields self)
    None)
  (defn init [self speedBasicDecimal angle otherAngle]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    None)
  (defn process [self layer]
    (import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
    (import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv mathUtil (MathUtil.getInstance))
    (setv velocityProperties (self.getVelocityProperties))
    (setv self.accumulatedX (int (+ self.accumulatedX (. (velocityProperties.getVelocityXBasicDecimalP) (getUnscaled)))))
    (setv self.accumulatedY (int (+ self.accumulatedY (. (velocityProperties.getVelocityYBasicDecimalP) (getUnscaled)))))
    (setv self.accumulatedZ (int (+ self.accumulatedZ (. (velocityProperties.getVelocityZBasicDecimalP) (getUnscaled)))))
    (layer.moveDXYZ (int (/ self.accumulatedX self.factorValue)) (int (/ self.accumulatedY self.factorValue)) (int (/ self.accumulatedZ self.factorValue)))
    (when (> (mathUtil.abs self.accumulatedX) self.factorValue)
      (setv self.accumulatedX 0))
    (when (> (mathUtil.abs self.accumulatedY) self.factorValue)
      (setv self.accumulatedY 0))
    (when (> (mathUtil.abs self.accumulatedZ) self.factorValue)
      (setv self.accumulatedZ 0))
    None))

; from org.allbinary.game.layer.AllBinaryGameLayer import AllBinaryGameLayer
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.logic.math.ScaleFactorFactory import ScaleFactorFactory

