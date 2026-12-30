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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.bounds.BoundsVisitorInterface [BoundsVisitorInterface])
(defclass ReverseVelocityBoundsVisitor [BoundsVisitorInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "velocityInterface" (vars self))
      (setv self.velocityInterface None))
    (when (not-in "layerInterface" (vars self))
      (setv self.layerInterface None))
    None)
  (defn __init__ [self #^ LayerInterface layerInterface]
    (import org.allbinary.game.physics.velocity.VelocityInterface [VelocityInterface])
    (import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
    (import org.allbinary.layer.LayerInterface [LayerInterface])
    (__class__._init_fields self)
    (setv self.layerInterface layerInterface)
    (setv velocityInterfaceCompositeInterface layerInterface)
    (setv self.velocityInterface (velocityInterfaceCompositeInterface.getVelocityProperties))
    None)
  (defn getX [self]
    (return (self.layerInterface.getXP)))
  (defn getY [self]
    (return (self.layerInterface.getYP)))
  (defn minX [self]
    (when (< (. (self.velocityInterface.getVelocityXBasicDecimalP) (getUnscaled)) 0)
      (. (self.velocityInterface.getVelocityXBasicDecimalP) (multiplyint (- 1))))
    None)
  (defn maxX [self]
    (when (> (. (self.velocityInterface.getVelocityXBasicDecimalP) (getUnscaled)) 0)
      (. (self.velocityInterface.getVelocityXBasicDecimalP) (multiplyint (- 1))))
    None)
  (defn minY [self]
    (when (< (. (self.velocityInterface.getVelocityYBasicDecimalP) (getUnscaled)) 0)
      (. (self.velocityInterface.getVelocityYBasicDecimalP) (multiplyint (- 1))))
    None)
  (defn maxY [self]
    (when (> (. (self.velocityInterface.getVelocityYBasicDecimalP) (getUnscaled)) 0)
      (. (self.velocityInterface.getVelocityYBasicDecimalP) (multiplyint (- 1))))
    None))

; from org.allbinary.game.physics.velocity.VelocityInterface import VelocityInterface
; from org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface import VelocityInterfaceCompositeInterface
; from org.allbinary.layer.LayerInterface import LayerInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

