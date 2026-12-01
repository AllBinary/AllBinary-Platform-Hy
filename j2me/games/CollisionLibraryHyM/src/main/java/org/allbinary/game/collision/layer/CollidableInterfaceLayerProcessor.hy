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
; package org.allbinary.game.collision.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.layer.LayerProcessor [LayerProcessor])
(defclass [java_inherited_overloads] CollidableInterfaceLayerProcessor [LayerProcessor]
  (defn __init__ [self]
    (import org.allbinary.game.collision.layer.CollidableInterfaceLayerManager [CollidableInterfaceLayerManager])
    (. (super) (__init__ (CollidableInterfaceLayerManager)))
    None)
  (defn processAt [self allBinaryLayerManager layerInterface index]
    (import org.allbinary.game.collision.layer.AllBinaryCollisionManager [AllBinaryCollisionManager])
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv collidableInterfaceCompositeInterface layerInterface)
    (when (. (collidableInterfaceCompositeInterface.getCollidableInferface) (isCollidable collidableInterfaceCompositeInterface))
      (. (AllBinaryCollisionManager.getInstance) (process (self.getLayerManager) collidableInterfaceCompositeInterface index)))
    None)
  (defn isProcessorLayer [self layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (if (layerInterface.implmentsCollidableInterface)
      (return True)
      (return False))
    None))

; from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

