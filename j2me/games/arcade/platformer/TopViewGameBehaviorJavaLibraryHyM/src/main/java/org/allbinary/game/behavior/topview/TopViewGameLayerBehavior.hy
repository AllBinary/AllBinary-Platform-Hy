; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.behavior.topview
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.behavior.GameLayerBehavior [GameLayerBehavior])
(defclass [java_inherited_overloads] TopViewGameLayerBehavior [GameLayerBehavior]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "maxGravityActionIndex" 0))
    (. (vars self) (setdefault "isJumpAction" False))
    (. (vars self) (setdefault "isJumpOver" False))
    (. (vars self) (setdefault "isFallingWithoutJumpAttempt" False))
    (. (vars self) (setdefault "gravityActionIndex" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "maxGravityActionIndex" (vars self))
      (setv self.maxGravityActionIndex 0))
    (setv self.isJumpAction True)
    (setv self.isJumpOver False)
    (setv self.isFallingWithoutJumpAttempt False)
    (setv self.gravityActionIndex 0)
    None)
  (defn __init__ [self maxGravityActionIndex]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.maxGravityActionIndex maxGravityActionIndex)
    None)
  (defn gravity [self]
    (when (= self.gravityActionIndex 0)
      (+= self.gravityActionIndex 1)
      (setv self.isFallingWithoutJumpAttempt True))
    None)
  (defn land [self velocityProperties]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (. (velocityProperties.getVelocityYBasicDecimalP) (setint 0))
    (self.landReset)
    None)
  (defn landReset [self]
    (setv self.gravityActionIndex 0)
    (setv self.isFallingWithoutJumpAttempt False)
    (setv self.isJumpAction True)
    (setv self.isJumpOver False)
    None)
  (defn up [self velocityProperties acceleration jumpBehavior accelerationMultiplier]
    (import org.allbinary.game.physics.acceleration.BasicAccelerationProperties [BasicAccelerationProperties])
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (if (not self.isJumpOver)
      (if (< self.gravityActionIndex self.maxGravityActionIndex)
        (do
          (setv acceleration2 (* (- (acceleration.getForward)) accelerationMultiplier))
          (. (velocityProperties.getVelocityYBasicDecimalP) (addint acceleration2))
          (velocityProperties.limitXYToForwardAndReverseMaxVelocity)
          (+= self.gravityActionIndex 1))
        None)
      None)
    (when self.isJumpAction
      (jumpBehavior.process)
      (setv self.isJumpAction False))
    None)
  (defn inputFrames [self velocityProperties]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (when (and (> self.gravityActionIndex 0) (> (. (velocityProperties.getVelocityYBasicDecimalP) (getUnscaled)) 0))
      (setv self.isJumpOver True))
    None))

; from org.allbinary.game.physics.acceleration.BasicAccelerationProperties import BasicAccelerationProperties
; from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties

