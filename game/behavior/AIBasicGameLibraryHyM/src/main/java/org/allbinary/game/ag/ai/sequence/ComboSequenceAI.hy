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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ag.ai.sequence.SequenceAI [SequenceAI])
(defclass [java_inherited_overloads] ComboSequenceAI [SequenceAI]
  (defn __init__ [self #^ (get list ArtificialIntelligenceInterface) artificialIntelligenceInterface #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ artificialIntelligenceInterface ownerLayerInterface gameInput))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv artificialIntelligenceInterfaceArray (self.getArtificialIntelligenceInterface))
    (setv size (len artificialIntelligenceInterfaceArray))
    (for [index (range 0 size)]
      (self.setIndex index)
      (java_super_call (super) "processAI" allBinaryLayerManager))
    None))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

