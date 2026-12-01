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
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] ArrayAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "artificialIntelligenceInterfaceArray" None))
    None)
  (defn _init_fields [self]
    (when (not-in "artificialIntelligenceInterfaceArray" (vars self))
      (setv self.artificialIntelligenceInterfaceArray None))
    None)
  (defn __init__ [self artificialIntelligenceInterface ownerLayerInterface gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.artificialIntelligenceInterfaceArray artificialIntelligenceInterface)
    None)
  (defn processAI [self allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv size (len self.artificialIntelligenceInterfaceArray))
    (for [index (range 0 size)]
      (. (get self.artificialIntelligenceInterfaceArray index) (processAI allBinaryLayerManager)))
    None)
  (defn getArtificialIntelligenceInterface [self]
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (return self.artificialIntelligenceInterfaceArray)))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

