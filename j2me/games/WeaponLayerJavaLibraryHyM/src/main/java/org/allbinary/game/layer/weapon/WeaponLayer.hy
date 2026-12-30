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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer [MultiPlayerGameLayer])
(import org.allbinary.game.tick.TickableInterface [TickableInterface])
(defclass [java_inherited_overloads] WeaponLayer [#* (java_bases MultiPlayerGameLayer TickableInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "initAnimationInterface" None))
    (. (vars self) (setdefault "destroyedAnimationInterface" None))
    (. (vars self) (setdefault "sourceLayerInterface" None))
    (. (vars self) (setdefault "totalDamage" 0))
    (. (vars self) (setdefault "initDamage" 0))
    (. (vars self) (setdefault "destroyed" False))
    (. (vars self) (setdefault "scoreableInterface" None))
    (. (vars self) (setdefault "movement" None))
    (. (vars self) (setdefault "weaponProperties" None))
    (. (vars self) (setdefault "multiPlayerType" 0))
    (. (vars self) (setdefault "collidableWeaponBehavior" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.NoScoreable [NoScoreable])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.animationInterface (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (when (not-in "initAnimationInterface" (vars self))
      (setv self.initAnimationInterface None))
    (when (not-in "destroyedAnimationInterface" (vars self))
      (setv self.destroyedAnimationInterface None))
    (setv self.sourceLayerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    (when (not-in "totalDamage" (vars self))
      (setv self.totalDamage 0))
    (when (not-in "initDamage" (vars self))
      (setv self.initDamage 0))
    (setv self.destroyed True)
    (setv self.scoreableInterface (NoScoreable.getInstance))
    (when (not-in "movement" (vars self))
      (setv self.movement None))
    (setv self.weaponProperties WeaponProperties.NULL_WEAPON_PROPERTIES)
    (when (not-in "multiPlayerType" (vars self))
      (setv self.multiPlayerType 0))
    (setv self.collidableWeaponBehavior (CollidableWeaponBehavior.getNullInstance))
    None)
  (defn __init__ [self #^ str name #^ RemoteInfo remoteInfo #^ int multiPlayerType #^ Movement movement #^ Animation animationInterface #^ Animation destroyedAnimationInterface #^ Rectangle rectangle #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.physics.movement.Movement [Movement])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ remoteInfo (. (BasicGroupFactory.getInstance) NONE_ARRAY) name rectangle viewPosition))
    (__class__._init_fields self)
    (setv self.initAnimationInterface animationInterface)
    (self.setAnimationInterface animationInterface)
    (setv self.destroyedAnimationInterface destroyedAnimationInterface)
    (setv self.movement movement)
    (setv self.multiPlayerType multiPlayerType)
    None)
  (defn setCollidableInferface [self #^ CollidableBaseBehavior collidableInferface]
    (import org.allbinary.game.collision.CollidableBaseBehavior [CollidableBaseBehavior])
    (java_super_call (super) "setCollidableInferface" collidableInferface)
    (setv self.collidableWeaponBehavior (self.getCollidableInferface))
    None)
  (defn initXYZ [self #^ int x #^ int y #^ int z]
    (setv self.x x)
    (setv self.y y)
    (setv self.z z)
    None)
  (defn init [self #^ AllBinaryLayer sourceLayerInterface #^ int angle #^ int otherAngle #^ WeaponProperties weaponProperties #^ ScoreableInterface scoreable]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (self.setWeaponPropertiesP weaponProperties)
    (self.setReadyForExplosion False)
    (self.setAnimationInterface (self.getInitAnimationInterfaceP))
    (self.setOwnerLayerInterface sourceLayerInterface)
    (self.collidableWeaponBehavior.init sourceLayerInterface)
    (self.setGroupInterfaces)
    (when (is-not scoreable None)
      (setv self.scoreableInterface scoreable))
    (setv self.totalDamage 0)
    (setv self.initDamage (weaponProperties.getDamage))
    (self.setDestroyed False)
    (self.movement.init (weaponProperties.getSpeed) angle otherAngle)
    None)
  (defn setGroupInterfaces [self]
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (setv basicGroupFactory (BasicGroupFactory.getInstance))
    (if (= (get (self.sourceLayerInterface.getGroupInterface) 0) basicGroupFactory.ENEMY)
      (self.setGroupInterface basicGroupFactory.ENEMY_ARRAY)
      (self.setGroupInterface (self.sourceLayerInterface.getGroupInterface)))
    None)
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (when (and (java_predicate self "isExhausted") (not (java_predicate self "isDestroyed")))
      (if (java_predicate self "isReadyForExplosion")
        (do
          (setv indexedAnimationInterface (self.getAnimationInterface))
          (setv currentFrame (indexedAnimationInterface.getFrame))
          (if (< currentFrame (- (indexedAnimationInterface.getAnimationSize) 1))
            (indexedAnimationInterface.nextFrame)
            (self.setDestroyed True)))
        (do
          (setv collidableWeaponBehavior (self.getCollidableInferface))
          (if (java_predicate collidableWeaponBehavior "isCollided")
            (do
              (self.setAnimationInterface self.destroyedAnimationInterface)
              (. (self.getMovement) (stop))
              (self.setReadyForExplosion True))
            (self.setDestroyed True)))))
    (self.movement.process self)
    (+= self.totalDamage (self.weaponProperties.getDissipation))
    None)
  (defn isDestroyed [self]
    (return self.destroyed))
  (defn damage [self #^ int damage #^ int damageType]
    (setv self.totalDamage (if (and (<= (setx _jw (+ self.totalDamage (* damage damage))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn givePoints [self #^ int total]
    (import org.allbinary.game.configuration.GameConfigurationUtil [GameConfigurationUtil])
    (self.scoreableInterface.addPoints (* (. (GameConfigurationUtil.getInstance) (getCompetitionValue)) total))
    None)
  (defn isExhausted [self]
    (if (or (> self.totalDamage (self.getInitDamage)) (< self.totalDamage 0))
      (return True)
      (return False))
    None)
  (defn getDamage [self #^ int damageType]
    (when (not (java_predicate self "isExhausted"))
      (setv total (if (and (<= (setx _jw (- (self.getInitDamage) self.totalDamage)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.givePoints total)
      (return total))
    (return 0))
  (defn setDestroyed [self #^ bool destroyed]
    (import org.allbinary.game.combat.destroy.DestroyedLayerProcessor [DestroyedLayerProcessor])
    (import org.allbinary.game.score.NoScoreable [NoScoreable])
    (setv self.destroyed destroyed)
    (when (java_predicate self "isDestroyed")
      (setv self.scoreableInterface (NoScoreable.getInstance))
      (. (DestroyedLayerProcessor.getInstance) (add self)))
    None)
  (defn getInitDamage [self]
    (return self.initDamage))
  (defn setAnimationInterface [self #^ Animation animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.animationInterface animationInterface)
    None)
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterface))
  (defn getInitAnimationInterfaceP [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.initAnimationInterface))
  (defn setInitAnimationInterfaceP [self #^ Animation initAnimationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.initAnimationInterface initAnimationInterface)
    None)
  (defn getDestroyedAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.destroyedAnimationInterface))
  (defn getOwnerLayerInterface [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.sourceLayerInterface))
  (defn setOwnerLayerInterface [self #^ AllBinaryLayer sourceLayerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.sourceLayerInterface sourceLayerInterface)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv viewPosition (self.getViewPosition))
    (self.animationInterface.paintXY graphics (- (viewPosition.getX) (self.getHalfWidth)) (- (viewPosition.getY) (self.getHalfHeight)))
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv viewPosition (self.getViewPosition))
    (self.animationInterface.paintThreedXYZ graphics (- (viewPosition.getX) (self.getHalfWidth)) (- (viewPosition.getY) (self.getHalfHeight)) (- (viewPosition.getZ) (self.getHalfDepth)))
    None)
  (defn getMovement [self]
    (import org.allbinary.physics.movement.Movement [Movement])
    (return self.movement))
  (defn setMovement [self #^ Movement movement]
    (import org.allbinary.physics.movement.Movement [Movement])
    (setv self.movement movement)
    None)
  (defn getType [self]
    (return (WeaponLayer.getStaticType)))
  (defn [staticmethod] getStaticType []
    (return 0))
  (defn getMultiPlayerType [self]
    (return self.multiPlayerType))
  (defn setWeaponPropertiesP [self #^ WeaponProperties weaponProperties]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (setv self.weaponProperties weaponProperties)
    None)
  (defn getWeaponPropertiesP [self]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (return self.weaponProperties))
  (defn implmentsTickableInterface [self]
    (return True))
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (self.initAnimationInterface.set gl)
    None))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.collision.CollidableBaseBehavior import CollidableBaseBehavior
; from org.allbinary.game.combat.destroy.DestroyedLayerProcessor import DestroyedLayerProcessor
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.configuration.GameConfigurationUtil import GameConfigurationUtil
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.game.score.NoScoreable import NoScoreable
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.physics.movement.Movement import Movement
; from org.allbinary.view.ViewPosition import ViewPosition
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(import org.allbinary.game.layer.weapon.CollidableWeaponBehavior [CollidableWeaponBehavior])

