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
(import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface [ArtificialIntelligenceInterfaceFactoryInterface])
(defclass TopUBoundBounceAIFactory [ArtificialIntelligenceInterfaceFactoryInterface]
  (defn getInstance [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (import org.allbinary.game.ag.ai.BoundBounceAI [BoundBounceAI])
    (import org.allbinary.game.ag.ai.ReverseVelocityBoundsVisitor [ReverseVelocityBoundsVisitor])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.bounds.TopULayerBounds [TopULayerBounds])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.game.physics.velocity.VelocityInterface [VelocityInterface])
    (import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface [VelocityInterfaceCompositeInterface])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv velocityInterfaceCompositeInterface ownerLayerInterface)
    (setv velocityInterface (velocityInterfaceCompositeInterface.getVelocityProperties))
    (setv maxDistancePerTick (>> (velocityInterface.getMaxForwardVelocity) (. (velocityInterface.getVelocityXBasicDecimalP) (getScaledFactor))))
    (setv halfWidth (+ (* (ownerLayerInterface.getWidth) 2) maxDistancePerTick 1))
    (setv halfHeight (+ (* (ownerLayerInterface.getHeight) 2) maxDistancePerTick 1))
    (setv point (. (PointFactory.getInstance) (createXY halfWidth (if (and (<= (setx _jw (+ halfHeight 60)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv rectangle (Rectangle point (- (displayInfo.getLastWidth) halfWidth (point.getX)) (- (displayInfo.getLastHeight) halfHeight (point.getY))))
    (return (BoundBounceAI ownerLayerInterface gameInput (TopULayerBounds rectangle) (ReverseVelocityBoundsVisitor ownerLayerInterface)))))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.bounds.TopULayerBounds import TopULayerBounds
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.physics.velocity.VelocityInterface import VelocityInterface
; from org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface import VelocityInterfaceCompositeInterface
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.util.ABHashtable import ABHashtable

