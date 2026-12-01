; Generated Code Do Not Modify
; package org.allbinary.game.layer.weapon
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.weapon.SimpleWeaponLayer [SimpleWeaponLayer])
(defclass [java_inherited_overloads] TempExplosionWeaponLayer [SimpleWeaponLayer]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "weaponProperties" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.weaponProperties (WeaponProperties (- 1) (- 1) 0 1000 (- (% (+ (int 0) 32768) 65536) 32768)))
    (setv self.timeDelayHelper (TimeDelayHelper 0))
    None)
  (defn __init__ [self name movement animationInterface rectangle viewPosition timeDelay]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.weapon.SimpleWeaponLayer [SimpleWeaponLayer])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.physics.movement.Movement [Movement])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ name RemoteInfo.REMOTE_INFO (- 1) movement animationInterface (SimpleWeaponLayer.createDestroyed) rectangle viewPosition))
    (__class__._init_fields self)
    (setv self.timeDelayHelper.delay timeDelay)
    None)
  (defn processTick [self allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (self.timeDelayHelper.isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime))
      (. (self.getCollidableInferface) (collide self self))
      (setv self.totalDamage (+ (self.getInitDamage) 1)))
    (java_super_call (super) "processTick" allBinaryLayerManager)
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.physics.movement.Movement import Movement
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

