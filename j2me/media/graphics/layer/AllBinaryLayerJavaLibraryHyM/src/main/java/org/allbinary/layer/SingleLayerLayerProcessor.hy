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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.layer.LayerProcessor [LayerProcessor])
(defclass [java_inherited_overloads] SingleLayerLayerProcessor [LayerProcessor]
  (defn __init__ [self]
    (import org.allbinary.layer.SingleLayerLayerManager [SingleLayerLayerManager])
    (. (super) (__init__ (SingleLayerLayerManager)))
    None)
  (defn process [self allBinaryLayerManager]
    (setv layerManager (self.getLayerManager))
    (self.processAt allBinaryLayerManager (layerManager.getLayerAt 0) 0)
    None))


