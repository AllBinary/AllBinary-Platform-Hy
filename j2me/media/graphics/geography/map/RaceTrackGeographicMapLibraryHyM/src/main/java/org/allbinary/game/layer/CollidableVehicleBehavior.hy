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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior [CollidableDestroyableDamageableBehavior])
(defclass [java_inherited_overloads] CollidableVehicleBehavior [CollidableDestroyableDamageableBehavior]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "totalImpactVelocity" 0))
    (. (vars self) (setdefault "halfImpactVelocityX" 0))
    (. (vars self) (setdefault "halfImpactVelocityY" 0))
    None)
  (defn _init_fields [self]
    (setv self.totalImpactVelocity 0)
    (when (not-in "halfImpactVelocityX" (vars self))
      (setv self.halfImpactVelocityX 0))
    (when (not-in "halfImpactVelocityY" (vars self))
      (setv self.halfImpactVelocityY 0))
    None)
  (defn __init__ [self #^ bool collidable]
    (__class__._java_defaults self)
    (. (super) (__init__ collidable))
    (__class__._init_fields self)
    None)
  (defn collide [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterface [PickedUpLayerInterface])
    (import org.allbinary.game.collision.CollisionType [CollisionType])
    (import org.allbinary.game.collision.CollisionTypeFactory [CollisionTypeFactory])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv collisionTypeFactory (CollisionTypeFactory.getInstance))
    (setv collisionType (. (collidableInterfaceCompositeInterface.getCollidableInferface) (getCollisionTypeWith ownerLayer)))
    (cond
      (is collisionType collisionTypeFactory.PICKUP)
        (do
          (setv collidableDestroyableDamageableLayer ownerLayer)
          (. (collidableDestroyableDamageableLayer.getPickupBehavior) (doPickupLayer collidableInterfaceCompositeInterface)))
      (is collisionType collisionTypeFactory.COLLISION)
        (java_super_call (super) "collide" ownerLayer collidableInterfaceCompositeInterface)
      True
        (self.collideVehicle ownerLayer collidableInterfaceCompositeInterface))
    None)
  (defn collideInterface [self #^ CollidableCompositeLayer ownerLayer #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (ForcedLogUtil.log "Don't Use Interface Version It Is Slower" self)
    None)
  (defn collideVehicle [self #^ CollidableCompositeLayer ownerLayer #^ VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface]
    (setv ownerVehicleLayerInterface ownerLayer)
    (setv ownerVehicleProperties (ownerVehicleLayerInterface.getVehicleProperties))
    (setv vehicleProperties (vehiclePropertiesCompositeInterface.getVehicleProperties))
    (setv impactVelocityX (- (. (ownerVehicleProperties.getVelocityProperties) (getVelocityXBasicDecimalP) (getUnscaled)) (. (vehicleProperties.getVelocityProperties) (getVelocityXBasicDecimalP) (getUnscaled))))
    (setv impactVelocityY (- (. (ownerVehicleProperties.getVelocityProperties) (getVelocityYBasicDecimalP) (getUnscaled)) (. (vehicleProperties.getVelocityProperties) (getVelocityYBasicDecimalP) (getUnscaled))))
    (if (!= impactVelocityX 0)
      (do
        (setv self.halfImpactVelocityX (>> (int impactVelocityX) (& (int 1) 63)))
        (. (ownerVehicleProperties.getVelocityProperties) (getVelocityXBasicDecimalP) (addlong self.halfImpactVelocityX))
        (. (vehicleProperties.getVelocityProperties) (getVelocityXBasicDecimalP) (addlong self.halfImpactVelocityX)))
      None)
    (if (!= impactVelocityY 0)
      (do
        (setv self.halfImpactVelocityY (>> (int impactVelocityY) (& (int 1) 63)))
        (. (ownerVehicleProperties.getVelocityProperties) (getVelocityYBasicDecimalP) (addlong self.halfImpactVelocityY))
        (. (vehicleProperties.getVelocityProperties) (getVelocityXBasicDecimalP) (addlong self.halfImpactVelocityY)))
      None)
    (self.collideFriction ownerVehicleLayerInterface)
    (self.collideFriction vehiclePropertiesCompositeInterface)
    (setv self.totalImpactVelocity (if (and (<= (setx _jw (+ impactVelocityX impactVelocityY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    None)
  (defn collideFriction [self #^ VehiclePropertiesCompositeInterface vehiclePropertiesCompositeInterface]
    (setv vehicleFrictionProperties (. (vehiclePropertiesCompositeInterface.getVehicleProperties) (getVehicleFrictionProperties)))
    (. (vehiclePropertiesCompositeInterface.getVehicleProperties) (getVehicleFrictionProperties) (friction (. (vehiclePropertiesCompositeInterface.getVehicleProperties) (getVelocityProperties)) (vehicleFrictionProperties.getCrashFrictionNominator)))
    None))

; from org.allbinary.game.layer.pickup.PickedUpLayerInterface import PickedUpLayerInterface
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
; from org.allbinary.game.collision.CollisionType import CollisionType
; from org.allbinary.game.collision.CollisionTypeFactory import CollisionTypeFactory
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer

