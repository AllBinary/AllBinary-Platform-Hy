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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AllBinaryCollisionManager []
  (setv #^ AllBinaryCollisionManager allBinaryCollisionManager None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (return AllBinaryCollisionManager.allBinaryCollisionManager))
  (defn process [self #^ LayerManager layerManager #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface #^ int startIndex]
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.layer.LayerManager [LayerManager])
    (setv size (layerManager.getSize))
    (for [index (range (if (and (<= (setx _jw (+ startIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) size)]
      (setv collidableInterfaceCompositeInterface2 (layerManager.getLayerAt index))
      (self.collide layerManager collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2))
    None)
  (defn collide [self #^ LayerManager layerManager #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2]
    (import org.allbinary.game.collision.CollidableBaseBehavior [CollidableBaseBehavior])
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.layer.LayerManager [LayerManager])
    (setv collidableBase2 (collidableInterfaceCompositeInterface2.getCollidableInferface))
    (setv collidableBase (collidableInterfaceCompositeInterface.getCollidableInferface))
    (when (collidableBase2.isCollidable collidableInterfaceCompositeInterface)
      (when (collidableBase.isCollisionInterface collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)
        (collidableBase.collideInterface collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface2)
        (collidableBase2.collideInterface collidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)))
    None))

; from org.allbinary.game.collision.CollidableBaseBehavior import CollidableBaseBehavior
; from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.layer.LayerManager import LayerManager
(defn _AllBinaryCollisionManager_allBinaryCollisionManager []
  (return (AllBinaryCollisionManager)))

(lazy_static AllBinaryCollisionManager "allBinaryCollisionManager" _AllBinaryCollisionManager_allBinaryCollisionManager)

