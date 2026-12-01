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
(import org.allbinary.game.ag.ai.ArrayAI [ArrayAI])
(defclass [java_inherited_overloads] SequenceAI [ArrayAI]
  (setv #^ str SEQUENCE_AI "Sequence AI")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "index" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "index" (vars self))
      (setv self.index 0))
    None)
  (defn __init__ [self artificialIntelligenceInterfaceArray ownerLayerInterface gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ artificialIntelligenceInterfaceArray ownerLayerInterface gameInput))
    (__class__._init_fields self)
    None)
  (defn processAI [self allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (. (get (self.getArtificialIntelligenceInterface) self.index) (processAI allBinaryLayerManager))
    None)
  (defn next [self]
    (import org.allbinary.ai.ArtificialIntelligence [ArtificialIntelligence])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.ai.ArtificialIntelligenceTransitionInterface [ArtificialIntelligenceTransitionInterface])
    (+= self.index 1)
    (setv artificialIntelligenceInterface (self.getSelectedArtificialIntelligenceInterface))
    (when (= (artificialIntelligenceInterface.getId) ArtificialIntelligence.AI_ID)
      (setv artificialIntelligenceTransitionInterface artificialIntelligenceInterface)
      (artificialIntelligenceTransitionInterface.transition))
    None)
  (defn getIndex [self]
    (return self.index))
  (defn setIndex [self index]
    (setv self.index index)
    None)
  (defn getSelectedArtificialIntelligenceInterface [self]
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (return (get (self.getArtificialIntelligenceInterface) self.index)))
  (defn getName [self]
    (return SequenceAI.SEQUENCE_AI))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append " Selected AI: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString (self.getSelectedArtificialIntelligenceInterface))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.ai.ArtificialIntelligence import ArtificialIntelligence
; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.ai.ArtificialIntelligenceTransitionInterface import ArtificialIntelligenceTransitionInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

