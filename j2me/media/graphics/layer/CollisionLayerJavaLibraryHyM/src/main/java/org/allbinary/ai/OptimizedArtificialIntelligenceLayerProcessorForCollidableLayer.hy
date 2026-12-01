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
; package org.allbinary.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.layer.LayerProcessor [LayerProcessor])
(defclass [java_inherited_overloads] OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer [LayerProcessor]
  (defn __init__ [self]
    (import org.allbinary.ai.OptimizedArtificialIntelligenceLayerManager [OptimizedArtificialIntelligenceLayerManager])
    (. (super) (__init__ (OptimizedArtificialIntelligenceLayerManager)))
    None)
  (defn processAt [self allBinaryLayerManager layerInterface index]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv artificialIntelligenceCompositeInterface layerInterface)
    (. (artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface) (processAI allBinaryLayerManager))
    None)
  (defn isProcessorLayer [self layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (if (layerInterface.implmentsArtificialIntelligenceCompositeInterface)
      (return True)
      (return False))
    None))

; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

