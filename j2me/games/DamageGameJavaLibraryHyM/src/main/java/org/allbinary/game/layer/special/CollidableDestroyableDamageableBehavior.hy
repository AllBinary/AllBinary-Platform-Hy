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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.collision.CollidableBaseBehavior [CollidableBaseBehavior])
(defclass [java_inherited_overloads] CollidableDestroyableDamageableBehavior [CollidableBaseBehavior]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "damageUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.combat.damage.DamageUtil [DamageUtil])
    (setv self.damageUtil (DamageUtil.getInstance))
    None)
  (defn __init__ [self #^ bool collidable]
    (__class__._java_defaults self)
    (. (super) (__init__ collidable))
    (__class__._init_fields self)
    None)
  (defn isCollision [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collisionLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (when (!= (get (ownerLayer.getGroupInterface) 0) (get (collisionLayer.getGroupInterface) 0))
      (return (java_super_call (super) "isCollision" ownerLayer collisionLayer)))
    (return False))
  (defn collide [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (setv ownerCollidableDestroyableDamageableLayer ownerLayer)
    (setv collidableDestroyableDamageableLayer collidableInterfaceCompositeInterface)
    (ownerCollidableDestroyableDamageableLayer.damage (collidableDestroyableDamageableLayer.getDamage 0) 0)
    None)
  (defn isCollisionInterface [self #^ CollidableCompositeLayer ownerLayer #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log "No Longer Used" self)
    (return False))
  (defn collideInterface [self #^ CollidableCompositeLayer ownerLayer #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface]
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log "No Longer Used" self)
    None))

; from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
; from org.allbinary.game.combat.damage.DamageUtil import DamageUtil
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil

