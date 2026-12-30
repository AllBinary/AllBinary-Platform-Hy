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
; package org.allbinary.game.collision
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.layer.LayerProcessor [LayerProcessor])
(defclass [java_inherited_overloads] OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer [LayerProcessor]
  (defn __init__ [self]
    (import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerManager [OptimizedAllBinaryCollisionLayerManager])
    (. (super) (__init__ (OptimizedAllBinaryCollisionLayerManager)))
    None)
  (defn processAt [self #^ AllBinaryLayerManager allBinaryLayerManager #^ AllBinaryLayer layerInterface #^ int startIndex]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.layer.LayerManager [LayerManager])
    (setv collidableInterfaceCompositeInterface layerInterface)
    (setv collidableBase (collidableInterfaceCompositeInterface.getCollidableInferface))
    (when (collidableBase.isCollidable collidableInterfaceCompositeInterface)
      (setv layerManager (self.getLayerManager))
      (setv size (layerManager.getSize))
      (setv collidableInterfaceCompositeInterface2 None)
      (setv collidableBase2 None)
      (for [index (range (if (and (<= (setx _jw (+ startIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) size)]
        (setv collidableInterfaceCompositeInterface2 (layerManager.getLayerAt index))
        (setv collidableBase2 (collidableInterfaceCompositeInterface2.getCollidableInferface))
        (when (and (collidableBase2.isCollidable collidableInterfaceCompositeInterface) (collidableBase.isCollision collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2))
          (collidableBase.collide collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)
          (collidableBase2.collide collidableInterfaceCompositeInterface2 collidableInterfaceCompositeInterface))))
    None)
  (defn isProcessorLayer [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (if (layerInterface.implmentsCollidableInterface)
      (return True)
      (return False))
    None))

; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.layer.LayerManager import LayerManager

