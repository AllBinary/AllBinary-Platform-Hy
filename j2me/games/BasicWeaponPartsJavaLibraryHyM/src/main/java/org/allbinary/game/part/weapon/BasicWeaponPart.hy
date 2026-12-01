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
; package org.allbinary.game.part.weapon
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.part.PartInterface [PartInterface])
(import org.allbinary.game.part.weapon.SalvoInterface [SalvoInterface])
(defclass BasicWeaponPart [#* (java_bases PartInterface SalvoInterface)]
  (setv #^ BasicWeaponPart NULL_BASIC_WEAPON_PART None)
  (defn _init_fields [self]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.NoScoreable [NoScoreable])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.animationInterface (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (setv self.ownerLayerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    (setv self.weaponProperties WeaponProperties.NULL_WEAPON_PROPERTIES)
    (setv self.scoreableInterface (NoScoreable.getInstance))
    (setv self.relativeRelationship RelativeRelationship.NULL_RELATIVE_RELATIONSHIP)
    None)
  (defn [staticmethod] createBasicWeaponPart [animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.NoScoreable [NoScoreable])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (BasicWeaponPart animationInterface AllBinaryLayer.NULL_ALLBINARY_LAYER WeaponProperties.NULL_WEAPON_PROPERTIES (NoScoreable.getInstance) RelativeRelationship.NULL_RELATIVE_RELATIONSHIP)))
  (defn __init__ [self animationInterface sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (__class__._init_fields self)
    (self.init sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)
    (self.setAnimationInterface animationInterface)
    None)
  (defn init [self sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (self.setOwnerLayerInterface sourceLayerInterface)
    (self.setWeaponProperties weaponProperties)
    (setv self.scoreableInterface scoreableInterface)
    (setv self.relativeRelationship relativeRelationship)
    None)
  (defn process [self allbinaryLayerManager angle otherAngle]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.processScore allbinaryLayerManager angle otherAngle (self.getWeaponProperties) self.scoreableInterface)
    None)
  (defn processScore [self allbinaryLayerManager angle otherAngle weaponProperties scoreableInterface]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (raise (Exception (. (CommonStrings.getInstance) NOT_IMPLEMENTED))))
  (defn getOwnerLayerInterface [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.ownerLayerInterface))
  (defn setOwnerLayerInterface [self ownerLayerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.ownerLayerInterface ownerLayerInterface)
    None)
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterface))
  (defn setAnimationInterface [self animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.animationInterface animationInterface)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv viewPosition (. (self.getOwnerLayerInterface) (getViewPosition)))
    (setv viewX (viewPosition.getX))
    (setv viewY (viewPosition.getY))
    (self.animationInterface.paintXY graphics viewX viewY)
    None)
  (defn paintThreed [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getWeaponProperties [self]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (return self.weaponProperties))
  (defn setWeaponProperties [self weaponProperties]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (setv self.weaponProperties weaponProperties)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.score.NoScoreable import NoScoreable
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.graphics.RelativeRelationship import RelativeRelationship
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(defn _BasicWeaponPart_NULL_BASIC_WEAPON_PART []
  (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
  (return (BasicWeaponPart.createBasicWeaponPart (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))))

(lazy_static BasicWeaponPart "NULL_BASIC_WEAPON_PART" _BasicWeaponPart_NULL_BASIC_WEAPON_PART)

