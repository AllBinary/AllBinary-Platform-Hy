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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface [ArtificialIntelligenceInterfaceFactoryInterface])
(defclass KeyPressesAIFactory [ArtificialIntelligenceInterfaceFactoryInterface]
  (defn getInstance [self hashtable ownerLayerInterface gameInput]
    (import org.allbinary.game.ag.ai.MultiKeyPressesAI [MultiKeyPressesAI])
    (import org.allbinary.game.ag.ai.KeyPressesAI [KeyPressesAI])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv isSingleKeyProcessing (java_predicate (InputFeatureFactory.getInstance) "isSingleKeyProcessing"))
    (if isSingleKeyProcessing
      (return (KeyPressesAI hashtable ownerLayerInterface gameInput))
      (return (MultiKeyPressesAI hashtable ownerLayerInterface gameInput)))
    None))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.util.ABHashtable import ABHashtable

