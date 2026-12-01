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
; package org.allbinary.game.ag.ai.scroller
(import __future__ [annotations])
(import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface [ArtificialIntelligenceInterfaceFactoryInterface])
(defclass RandomPatrolFlockingFiringAIFactory [ArtificialIntelligenceInterfaceFactoryInterface]
  (defn getInstance [self hashtable ownerLayerInterface gameInput]
    (import org.allbinary.game.ag.ai.scroller.RandomPatrolAI [RandomPatrolAI])
    (import org.allbinary.game.ag.ai.scroller.TimedFireAI [TimedFireAI])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.ag.ai.ArrayAI [ArrayAI])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv artificialIntelligenceInterface (* [None] 2))
    (setv (get artificialIntelligenceInterface 0) (RandomPatrolAI hashtable ownerLayerInterface gameInput))
    (setv (get artificialIntelligenceInterface 1) (TimedFireAI 1800 ownerLayerInterface gameInput))
    (return (ArrayAI artificialIntelligenceInterface ownerLayerInterface gameInput))))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.ag.ai.ArrayAI import ArrayAI
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.util.ABHashtable import ABHashtable

