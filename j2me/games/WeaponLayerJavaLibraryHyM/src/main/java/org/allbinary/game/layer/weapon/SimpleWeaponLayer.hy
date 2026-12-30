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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.weapon.WeaponLayer [WeaponLayer])
(defclass [java_inherited_overloads] SimpleWeaponLayer [WeaponLayer]
  (defn [staticmethod] createDestroyed []
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.animation.NullIndexedAnimationFactory [NullIndexedAnimationFactory])
    (import org.allbinary.game.combat.damage.ExplosionResources [ExplosionResources])
    (return (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (getProcedural (. (ExplosionResources.getInstance) THIRD_EXPLOSION_RESOURCE)) (getInstanceAnimation (. (NullIndexedAnimationFactory.getFactoryInstance) (getInstance 0))))))
  (defn __init__ [self #^ str name #^ RemoteInfo remoteInfo #^ int multiPlayerType #^ Movement movement #^ Animation animationInterface #^ Animation destroyedAnimationInterface #^ Rectangle rectangle #^ ViewPositionBase viewPosition]
    (import org.allbinary.game.layer.weapon.CollidableWeaponBehavior [CollidableWeaponBehavior])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.physics.movement.Movement [Movement])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ name remoteInfo multiPlayerType movement animationInterface destroyedAnimationInterface rectangle viewPosition))
    (self.setCollidableInferface (CollidableWeaponBehavior True))
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.animation.NullIndexedAnimationFactory import NullIndexedAnimationFactory
; from org.allbinary.game.combat.damage.ExplosionResources import ExplosionResources
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.physics.movement.Movement import Movement
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

