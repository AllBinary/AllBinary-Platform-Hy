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
; package org.allbinary.game.ag.ai.sequence
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.ag.ai.sequence.SequenceAI [SequenceAI])
(defclass [java_inherited_overloads] NumberLayersSequenceAI [SequenceAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "numberOfLayersLeft" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "numberOfLayersLeft" (vars self))
      (setv self.numberOfLayersLeft 0))
    None)
  (defn __init__ [self numberOfEnemiesLeft artificialIntelligenceInterface ownerLayerInterface gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ artificialIntelligenceInterface ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.numberOfLayersLeft numberOfEnemiesLeft)
    None)
  (defn processAI [self allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (when (= (self.getIndex) 0)
      (when (< (allBinaryLayerManager.getSize) self.numberOfLayersLeft)
        (self.setIndex 1)))
    (java_super_call (super) "processAI" allBinaryLayerManager)
    None))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

