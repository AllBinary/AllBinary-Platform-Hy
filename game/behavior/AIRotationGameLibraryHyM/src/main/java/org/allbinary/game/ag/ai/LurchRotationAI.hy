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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ag.ai.tactical.LurchAI [LurchAI])
(defclass [java_inherited_overloads] LurchRotationAI [LurchAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rotationAnimationInterface" None))
    None)
  (defn _init_fields [self]
    (when (not-in "rotationAnimationInterface" (vars self))
      (setv self.rotationAnimationInterface None))
    None)
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface [RotationAnimationInterfaceCompositeInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv rotationAnimationInterfaceCompositeInterface (self.getOwnerLayerInterface))
    (setv self.rotationAnimationInterface (rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface))
    (self.update)
    None)
  (defn reverse [self]
    (java_super_call (super) "reverse")
    (self.update)
    None)
  (defn update [self]
    (import org.allbinary.animation.RotationAnimationInterface [RotationAnimationInterface])
    (import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface [RotationAnimationInterfaceCompositeInterface])
    (import org.allbinary.math.AngleIncrementInfo [AngleIncrementInfo])
    (cond
      (= self.currentRelativeAngle 0)
        (do
          (setv rotationAnimationInterface self.rotationAnimationInterface)
          (setv angleIncrementInfo (. (rotationAnimationInterface.getAngleInfoP) (getAngleIncrementInfo)))
          (setv rotationAnimationInterfaceCompositeInterface (self.getOwnerLayerInterface))
          (rotationAnimationInterfaceCompositeInterface.setFrame (int angleIncrementInfo.RIGHT_FRAME)))
      (= self.currentRelativeAngle 180)
        (do
          (setv rotationAnimationInterface self.rotationAnimationInterface)
          (setv angleIncrementInfo (. (rotationAnimationInterface.getAngleInfoP) (getAngleIncrementInfo)))
          (setv rotationAnimationInterfaceCompositeInterface (self.getOwnerLayerInterface))
          (rotationAnimationInterfaceCompositeInterface.setFrame (int angleIncrementInfo.LEFT_FRAME))))
    None))

; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.RotationAnimationInterface import RotationAnimationInterface
; from org.allbinary.animation.RotationAnimationInterfaceCompositeInterface import RotationAnimationInterfaceCompositeInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.math.AngleIncrementInfo import AngleIncrementInfo

