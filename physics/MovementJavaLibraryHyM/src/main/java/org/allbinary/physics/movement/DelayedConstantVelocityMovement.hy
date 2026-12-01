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
; package org.allbinary.physics.movement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.physics.movement.BasicConstantVelocityMovement [BasicConstantVelocityMovement])
(defclass [java_inherited_overloads] DelayedConstantVelocityMovement [BasicConstantVelocityMovement]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "timeDelayHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.timeDelayHelper (TimeDelayHelper 60))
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
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (self.timeDelayHelper.isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime))
      (java_super_call (super) "process" layer))
    None))

; from org.allbinary.game.layer.AllBinaryGameLayer import AllBinaryGameLayer
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

