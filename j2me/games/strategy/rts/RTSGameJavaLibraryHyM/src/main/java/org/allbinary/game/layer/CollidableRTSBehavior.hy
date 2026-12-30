; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior [CollidableDestroyableDamageableBehavior])
(defclass [java_inherited_overloads] CollidableRTSBehavior [CollidableDestroyableDamageableBehavior]
  (defn __init__ [self #^ bool collidable]
    (. (super) (__init__ collidable))
    None)
  (defn isCollision [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollisionType [CollisionType])
    (import org.allbinary.game.collision.CollisionTypeFactory [CollisionTypeFactory])
    (setv collisionTypeFactory (CollisionTypeFactory.getInstance))
    (setv collisionType (. (collidableInterfaceCompositeInterface.getCollidableInferface) (getCollisionTypeWith ownerLayer)))
    (cond
      (is collisionType collisionTypeFactory.PICKUP)
        None
      (is collisionType collisionTypeFactory.COLLISION)
        (return (java_super_call (super) "isCollision" ownerLayer collidableInterfaceCompositeInterface))
      True
        (if (or (<= (collidableInterfaceCompositeInterface.getX2) (ownerLayer.getXP)) (<= (collidableInterfaceCompositeInterface.getY2) (ownerLayer.getYP)) (>= (collidableInterfaceCompositeInterface.getYP) (ownerLayer.getY2)) (>= (collidableInterfaceCompositeInterface.getXP) (ownerLayer.getX2)))
          (return False)
          (return True)))
    (return False))
  (defn collide [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollisionType [CollisionType])
    (import org.allbinary.game.collision.CollisionTypeFactory [CollisionTypeFactory])
    (setv collisionTypeFactory (CollisionTypeFactory.getInstance))
    (setv collisionType (. (collidableInterfaceCompositeInterface.getCollidableInferface) (getCollisionTypeWith ownerLayer)))
    (cond
      (is collisionType collisionTypeFactory.PICKUP)
        None
      (is collisionType collisionTypeFactory.COLLISION)
        (java_super_call (super) "collide" ownerLayer collidableInterfaceCompositeInterface)
      True
        (self.collideNone ownerLayer collidableInterfaceCompositeInterface))
    None)
  (defn collideNone [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterface]
    None))

; from org.allbinary.game.collision.CollisionType import CollisionType
; from org.allbinary.game.collision.CollisionTypeFactory import CollisionTypeFactory

