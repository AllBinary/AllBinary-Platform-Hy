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
(defclass [java_inherited_overloads] StopAtEdgeAI [BasicAI]
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
    (import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv velocityInterfaceCompositeInterface ownerLayerInterface)
    (setv velocityProperties (velocityInterfaceCompositeInterface.getVelocityProperties))
    (setv x (ownerLayerInterface.getXP))
    (setv y (ownerLayerInterface.getYP))
    (setv x2 (ownerLayerInterface.getX2))
    (setv y2 (ownerLayerInterface.getY2))
    (setv width (ownerLayerInterface.getWidth))
    (setv height (ownerLayerInterface.getHeight))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (when (> (+ x2 (. (velocityProperties.getVelocityXBasicDecimalP) (getScaled))) (displayInfo.getLastWidth))
      (ownerLayerInterface.setPosition (- (displayInfo.getLastWidth) width) y (ownerLayerInterface.getZP))
      (. (velocityProperties.getVelocityYBasicDecimalP) (setint 0)))
    (when (> (+ y2 (. (velocityProperties.getVelocityYBasicDecimalP) (getScaled))) (displayInfo.getLastHeight))
      (ownerLayerInterface.setPosition x (- (displayInfo.getLastHeight) height) (ownerLayerInterface.getZP))
      (. (velocityProperties.getVelocityXBasicDecimalP) (setint 0)))
    (when (< (+ x (. (velocityProperties.getVelocityXBasicDecimalP) (getScaled))) 0)
      (ownerLayerInterface.setPosition 0 y (ownerLayerInterface.getZP))
      (. (velocityProperties.getVelocityYBasicDecimalP) (setint 0)))
    (when (< (+ y (. (velocityProperties.getVelocityYBasicDecimalP) (getScaled))) 0)
      (ownerLayerInterface.setPosition x 0 (ownerLayerInterface.getZP))
      (. (velocityProperties.getVelocityXBasicDecimalP) (setint 0)))
    None))

; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.physics.velocity.BasicVelocityProperties import BasicVelocityProperties
; from org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface import VelocityInterfaceCompositeInterface
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

