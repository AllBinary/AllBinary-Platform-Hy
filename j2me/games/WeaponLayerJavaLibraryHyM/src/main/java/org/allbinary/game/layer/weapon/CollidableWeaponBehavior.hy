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
; package org.allbinary.game.layer.weapon
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior [CollidableDestroyableDamageableBehavior])
(defclass [java_inherited_overloads] CollidableWeaponBehavior [CollidableDestroyableDamageableBehavior]
  (setv #^ object NULL_COLLIDABLE_WEAPON_BEHAVIOR None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "collided" False))
    (. (vars self) (setdefault "collisionHelper" None))
    None)
  (defn _init_fields [self]
    (when (not-in "collided" (vars self))
      (setv self.collided False))
    (when (not-in "collisionHelper" (vars self))
      (setv self.collisionHelper None))
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR (. (NullUtil.getInstance) NULL_OBJECT))
      (setv CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR (CollidableWeaponBehavior False)))
    (return CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR))
  (defn __init__ [self #^ bool collidable]
    (__class__._java_defaults self)
    (import org.allbinary.game.collision.CollidableHelperFactory [CollidableHelperFactory])
    (. (super) (__init__ collidable))
    (__class__._init_fields self)
    (self.setCollided False)
    (self.setCollidable True)
    (setv self.collisionHelper (CollidableHelperFactory.getInstance))
    None)
  (defn init [self #^ AllBinaryLayer sourceLayerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (self.setCollided False)
    (self.collisionHelper.setOwnerLayerInterface sourceLayerInterface)
    None)
  (defn isCollision [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collisionLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (when (self.collisionHelper.isCollidable collisionLayer)
      (when (!= (get (ownerLayer.getGroupInterface) 0) (get (collisionLayer.getGroupInterface) 0))
        (return (java_super_call (super) "isCollision" ownerLayer collisionLayer))))
    (return False))
  (defn collide [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collisionLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (java_super_call (super) "collide" ownerLayer collisionLayer)
    (setv self.collided True)
    None)
  (defn isCollisionInterface [self #^ CollidableCompositeLayer ownerLayer #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (when (self.collisionHelper.isCollidable collidableInterfaceCompositeInterface)
      (setv layerInterface collidableInterfaceCompositeInterface)
      (when (!= (get (ownerLayer.getGroupInterface) 0) (get (layerInterface.getGroupInterface) 0))
        (when (self.layerCollisionUtil.isCollision ownerLayer layerInterface)
          (return True))))
    (return False))
  (defn collideInterface [self #^ CollidableCompositeLayer ownerLayer #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.game.combat.damage.DamageableInterface [DamageableInterface])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (setv ownerDamageableInterface ownerLayer)
    (setv damageableInterface collidableInterfaceCompositeInterface)
    (self.damageUtil.process ownerDamageableInterface damageableInterface)
    (setv self.collided True)
    None)
  (defn getCollisionTypeWith [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.game.collision.CollisionType [CollisionType])
    (import org.allbinary.game.collision.CollisionTypeFactory [CollisionTypeFactory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (. (CollisionTypeFactory.getInstance) COLLISION)))
  (defn isCollided [self]
    (return self.collided))
  (defn setCollided [self #^ bool collided]
    (setv self.collided collided)
    None))

; from org.allbinary.game.collision.CollidableHelperFactory import CollidableHelperFactory
; from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
; from org.allbinary.game.collision.CollisionHelper import CollisionHelper
; from org.allbinary.game.collision.CollisionType import CollisionType
; from org.allbinary.game.collision.CollisionTypeFactory import CollisionTypeFactory
; from org.allbinary.game.combat.damage.DamageableInterface import DamageableInterface
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.NullUtil import NullUtil
(defn _CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIOR []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static CollidableWeaponBehavior "NULL_COLLIDABLE_WEAPON_BEHAVIOR" _CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIOR)

