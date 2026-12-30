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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.ai.ArtificialIntelligenceTransitionInterface [ArtificialIntelligenceTransitionInterface])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] HorizontaRotationManeuverAI [#* (java_bases BasicAI ArtificialIntelligenceTransitionInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "currentSpeedDivisor" 0))
    (. (vars self) (setdefault "rotationAnimationInterface" None))
    (. (vars self) (setdefault "baseVelocityInterface" None))
    (. (vars self) (setdefault "velocityInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.circularIndexUtil (CircularIndexUtil.createInstanceAt 10 2147483647))
    (setv self.currentSpeedDivisor 5)
    (when (not-in "rotationAnimationInterface" (vars self))
      (setv self.rotationAnimationInterface None))
    (when (not-in "baseVelocityInterface" (vars self))
      (setv self.baseVelocityInterface None))
    (when (not-in "velocityInterface" (vars self))
      (setv self.velocityInterface None))
    None)
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.animation.RotationAnimationInterface [RotationAnimationInterface])
    (import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface [RotationAnimationInterfaceCompositeInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.game.physics.velocity.VelocityInterface [VelocityInterface])
    (import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.math.AngleIncrementInfo [AngleIncrementInfo])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv rotationAnimationInterfaceCompositeInterface (self.getOwnerLayerInterface))
    (setv self.rotationAnimationInterface (rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface))
    (setv velocityInterfaceCompositeInterface (self.getOwnerLayerInterface))
    (setv self.baseVelocityInterface (velocityInterfaceCompositeInterface.getVelocityProperties))
    (setv self.velocityInterface self.baseVelocityInterface)
    (setv rotationAnimationInterface self.rotationAnimationInterface)
    (setv angleIncrementInfo (. (rotationAnimationInterface.getAngleInfoP) (getAngleIncrementInfo)))
    (rotationAnimationInterfaceCompositeInterface.setFrame (int angleIncrementInfo.RIGHT_FRAME))
    None)
  (defn transition [self]
    (import org.allbinary.animation.RotationAnimationInterface [RotationAnimationInterface])
    (import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface [RotationAnimationInterfaceCompositeInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.math.AngleIncrementInfo [AngleIncrementInfo])
    (setv rotationAnimationInterface self.rotationAnimationInterface)
    (setv angleIncrementInfo (. (rotationAnimationInterface.getAngleInfoP) (getAngleIncrementInfo)))
    (setv rotationAnimationInterfaceCompositeInterface (self.getOwnerLayerInterface))
    (rotationAnimationInterfaceCompositeInterface.setFrame (int angleIncrementInfo.RIGHT_FRAME))
    (setv allbinaryLayer (self.getOwnerLayerInterface))
    (allbinaryLayer.setPosition (allbinaryLayer.getXP) 1 (allbinaryLayer.getZP))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.animation.RotationAnimationInterface [RotationAnimationInterface])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.math.AngleIncrementInfo [AngleIncrementInfo])
    (setv rotationAnimationInterface self.rotationAnimationInterface)
    (setv angleIncrementInfo (. (rotationAnimationInterface.getAngleInfoP) (getAngleIncrementInfo)))
    (setv frame (self.rotationAnimationInterface.getFrame))
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (when (and (<= (- (ownerLayerInterface.getXP) (ownerLayerInterface.getWidth)) 0) (= frame (int angleIncrementInfo.LEFT_FRAME)))
      (self.reverse)
      (self.drop))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (when (and (> (+ (ownerLayerInterface.getX2) (ownerLayerInterface.getWidth)) (displayInfo.getLastWidth)) (= frame (int angleIncrementInfo.RIGHT_FRAME)))
      (self.reverse)
      (self.accelerate)
      (self.drop))
    (setv index (self.circularIndexUtil.getIndex))
    (when (and (= (java_irem index self.currentSpeedDivisor) 0) (= (if (>= index 0) (% index 2) (- (% (- index) 2))) 0))
      (java_super_call (super) "processKeyAI" Canvas.UP)
      (self.velocityInterface.limitMaxXYVelocity (java_divide (self.velocityInterface.getMaxForwardVelocity) self.currentSpeedDivisor)))
    (self.circularIndexUtil.next)
    (cond
      (= frame (int angleIncrementInfo.LEFT_FRAME))
        (java_super_call (super) "processKeyAI" Canvas.KEY_NUM0)
      (= frame (int angleIncrementInfo.RIGHT_FRAME))
        (java_super_call (super) "processKeyAI" Canvas.KEY_POUND))
    None)
  (defn reverse [self]
    (import org.allbinary.animation.RotationAnimationInterface [RotationAnimationInterface])
    (import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface [RotationAnimationInterfaceCompositeInterface])
    (import org.allbinary.math.AngleIncrementInfo [AngleIncrementInfo])
    (setv rotationAnimationInterface self.rotationAnimationInterface)
    (setv angleIncrementInfo (. (rotationAnimationInterface.getAngleInfoP) (getAngleIncrementInfo)))
    (setv frame (self.rotationAnimationInterface.getFrame))
    (cond
      (= frame (int angleIncrementInfo.LEFT_FRAME))
        (do
          (setv rotationAnimationInterfaceCompositeInterface (self.getOwnerLayerInterface))
          (rotationAnimationInterfaceCompositeInterface.setFrame (int angleIncrementInfo.RIGHT_FRAME))
          (self.baseVelocityInterface.zero))
      (= frame (int angleIncrementInfo.RIGHT_FRAME))
        (do
          (setv rotationAnimationInterfaceCompositeInterface (self.getOwnerLayerInterface))
          (rotationAnimationInterfaceCompositeInterface.setFrame (int angleIncrementInfo.LEFT_FRAME))
          (self.baseVelocityInterface.zero)))
    None)
  (defn accelerate [self]
    (when (> self.currentSpeedDivisor 1)
      (setv self.currentSpeedDivisor (if (!= self.currentSpeedDivisor (- 2147483648)) (- self.currentSpeedDivisor 1) 2147483647)))
    None)
  (defn drop [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv y (ownerLayerInterface.getYP))
    (if (> (+ (ownerLayerInterface.getY2) (ownerLayerInterface.getHeight)) (displayInfo.getLastHeight))
      (setv y 0)
      (+= y (+ (ownerLayerInterface.getHeight) 1)))
    (ownerLayerInterface.setPosition (ownerLayerInterface.getXP) y (ownerLayerInterface.getZP))
    None)
  (defn getId [self]
    (import org.allbinary.ai.ArtificialIntelligence [ArtificialIntelligence])
    (return ArtificialIntelligence.AI_ID)))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.ai.ArtificialIntelligence import ArtificialIntelligence
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.RotationAnimationInterface import RotationAnimationInterface
; from org.allbinary.animation.RotationAnimationInterfaceCompositeInterface import RotationAnimationInterfaceCompositeInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.game.physics.velocity.VelocityInterface import VelocityInterface
; from org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface import VelocityInterfaceCompositeInterface
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.math.AngleIncrementInfo import AngleIncrementInfo
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

