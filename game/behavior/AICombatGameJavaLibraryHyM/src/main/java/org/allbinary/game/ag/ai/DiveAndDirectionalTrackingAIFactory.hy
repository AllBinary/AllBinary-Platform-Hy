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
(defclass DiveAndDirectionalTrackingAIFactory [ArtificialIntelligenceInterfaceFactoryInterface]
  (defn getInstance [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (import org.allbinary.game.ag.ai.ThrustAIVisitorFactory [ThrustAIVisitorFactory])
    (import org.allbinary.game.ag.ai.BasicProbabilityAIDataFactory [BasicProbabilityAIDataFactory])
    (import org.allbinary.game.ag.ai.LastKeyAIVisitorFactory [LastKeyAIVisitorFactory])
    (import org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI [DiveAndDirectionalTrackingAI])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory [BasicRandomAIFactory])
    (import org.allbinary.game.ai.BasicAI [BasicAI])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv visitorCanBeNull (hashtable.get BasicAI.AI_VISITOR))
    (when (is visitorCanBeNull None)
      (setv visitorCanBeNull (ThrustAIVisitorFactory.getInstance)))
    (setv hashtable2 (. (BasicProbabilityAIDataFactory) (getInstance)))
    (hashtable2.put BasicAI.AI_VISITOR (LastKeyAIVisitorFactory.getInstance))
    (setv artificialIntelligenceInterface (. (BasicRandomAIFactory) (getInstance hashtable2 ownerLayerInterface gameInput)))
    (return (DiveAndDirectionalTrackingAI ownerLayerInterface artificialIntelligenceInterface gameInput visitorCanBeNull))))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.ag.ai.tactical.BasicRandomAIFactory import BasicRandomAIFactory
; from org.allbinary.game.ai.BasicAI import BasicAI
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.util.visitor.Visitor import Visitor
; from org.allbinary.util.ABHashtable import ABHashtable

