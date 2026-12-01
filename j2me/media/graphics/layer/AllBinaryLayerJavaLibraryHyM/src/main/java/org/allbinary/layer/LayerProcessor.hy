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
; package org.allbinary.layer
(import __future__ [annotations])
(import org.allbinary.layer.LayerProcessorInterface [LayerProcessorInterface])
(defclass LayerProcessor [LayerProcessorInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "layerManager" (vars self))
      (setv self.layerManager None))
    None)
  (defn __init__ [self layerManager]
    (__class__._init_fields self)
    (setv self.layerManager layerManager)
    None)
  (defn processAt [self allBinaryLayerManager layerInterface index]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn isProcessorLayer [self layerInterface]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn getLayerManager [self]
    (return self.layerManager))
  (defn process [self allBinaryLayerManager]
    (setv layerManager (self.getLayerManager))
    (setv size (layerManager.getSize))
    (for [index (range 0 size)]
      (self.processAt allBinaryLayerManager (layerManager.getLayerAt index) index))
    None))

; from org.allbinary.string.CommonStrings import CommonStrings

