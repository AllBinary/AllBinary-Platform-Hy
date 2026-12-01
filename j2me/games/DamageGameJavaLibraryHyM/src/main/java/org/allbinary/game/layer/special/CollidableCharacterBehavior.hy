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
; package org.allbinary.game.layer.special
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior [CollidableDestroyableDamageableBehavior])
(defclass [java_inherited_overloads] CollidableCharacterBehavior [CollidableDestroyableDamageableBehavior]
  (defn __init__ [self collidable]
    (. (super) (__init__ collidable))
    None)
  (defn collide [self ownerLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollisionType [CollisionType])
    (import org.allbinary.game.collision.CollisionTypeFactory [CollisionTypeFactory])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterface [PickedUpLayerInterface])
    (setv collisionTypeFactory (CollisionTypeFactory.getInstance))
    (setv collisionType (. (collidableInterfaceCompositeInterface.getCollidableInferface) (getCollisionTypeWith ownerLayer)))
    (if (= collisionType collisionTypeFactory.PICKUP)
      (do
        (setv collidableDestroyableDamageableLayer ownerLayer)
        (. (collidableDestroyableDamageableLayer.getPickupBehavior) (doPickupLayer collidableInterfaceCompositeInterface)))
      (java_super_call (super) "collide" ownerLayer collidableInterfaceCompositeInterface))
    None)
  (defn collideInterface [self ownerLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    None))

; from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
; from org.allbinary.game.collision.CollisionType import CollisionType
; from org.allbinary.game.collision.CollisionTypeFactory import CollisionTypeFactory
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.game.layer.pickup.PickedUpLayerInterface import PickedUpLayerInterface
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil

