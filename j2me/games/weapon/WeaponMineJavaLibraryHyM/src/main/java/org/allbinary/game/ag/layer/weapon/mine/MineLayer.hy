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
; package org.allbinary.game.ag.layer.weapon.mine
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.weapon.SimpleWeaponLayer [SimpleWeaponLayer])
(defclass [java_inherited_overloads] MineLayer [SimpleWeaponLayer]
  (setv #^ str NAME "MineLayer")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "viewPositionEventHandler" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.view.event.ViewPositionEventHandler [ViewPositionEventHandler])
    (setv self.viewPositionEventHandler (ViewPositionEventHandler.getInstance))
    None)
  (defn __init__ [self #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources [MineWeaponResources])
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.physics.movement.NoMovementFactory [NoMovementFactory])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ MineLayer.NAME RemoteInfo.REMOTE_INFO (- 1) (. (NoMovementFactory.getInstance) (getMovmentInstance)) (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get (. (MineWeaponResources.getInstance) RESOURCE)) (getInstance 0)) (SimpleWeaponLayer.createDestroyed) (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) 10 10) viewPosition))
    (__class__._init_fields self)
    None)
  (defn initXYZ [self #^ int x #^ int y #^ int z]
    (import org.allbinary.ag.weapon.media.audio.DropWeaponSound [DropWeaponSound])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (self.setPosition (if (and (<= (setx _jw (+ x 5)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y 5)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) z)
    (self.viewPositionEventHandler.addListener self)
    (. (SecondaryPlayerQueueFactory.getInstance) (add (DropWeaponSound.getInstance)))
    None)
  (defn damage [self #^ int damage #^ int damageType]
    (setv self.totalDamage (+ (self.getInitDamage) 1))
    None)
  (defn getDamage [self #^ int damageType]
    (java_super_call (super) "getDamage" damageType)
    (return (self.getInitDamage)))
  (defn setDestroyed [self #^ bool destroyed]
    (java_super_call (super) "setDestroyed" destroyed)
    (when (java_predicate self "isDestroyed")
      (self.viewPositionEventHandler.removeListener self))
    None))

; from org.allbinary.ag.weapon.media.audio.DropWeaponSound import DropWeaponSound
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.physics.movement.NoMovementFactory import NoMovementFactory
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
; from org.allbinary.view.event.ViewPositionEventHandler import ViewPositionEventHandler

