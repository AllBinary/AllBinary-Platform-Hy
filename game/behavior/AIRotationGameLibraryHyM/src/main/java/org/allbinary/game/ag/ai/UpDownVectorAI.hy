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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] UpDownVectorAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "velocityInterface" None))
    (. (vars self) (setdefault "index" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "velocityInterface" (vars self))
      (setv self.velocityInterface None))
    (setv self.index 0)
    None)
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv velocityInterfaceCompositeInterface (self.getOwnerLayerInterface))
    (setv self.velocityInterface (velocityInterfaceCompositeInterface.getVelocityProperties))
    (. (self.velocityInterface.getVelocityYBasicDecimalP) (setint 0))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (setv y (* (. (self.getOwnerLayerInterface) (getHeight)) 270))
    (cond
      (< self.index 5)
        (do
          (setv basicDecimal (self.velocityInterface.getVelocityYBasicDecimalP))
          (basicDecimal.setint 0)
          (basicDecimal.addint y)
          (setv self.index (if (!= self.index 2147483647) (+ self.index 1) (- 2147483648))))
      (< self.index 10)
        (do
          (setv basicDecimal (self.velocityInterface.getVelocityYBasicDecimalP))
          (basicDecimal.setint 0)
          (basicDecimal.subtractint y)
          (setv self.index (if (!= self.index 2147483647) (+ self.index 1) (- 2147483648))))
      True
        (do
          (setv self.index 0)
          (self.processAI allBinaryLayerManager)))
    None))

; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface import VelocityInterfaceCompositeInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal

