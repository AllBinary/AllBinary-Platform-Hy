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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
(defclass [java_inherited_overloads] BasicProjectileWeaponPart [BasicWeaponPart]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "weaponLayerCircularStaticPool" None))
    None)
  (defn _init_fields [self]
    (when (not-in "weaponLayerCircularStaticPool" (vars self))
      (setv self.weaponLayerCircularStaticPool None))
    None)
  (defn [staticmethod] createBasicProjectileWeaponPart [#^ Animation animationInterface #^ WeaponLayerCircularPool weaponLayerCircularStaticPool]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.layer.weapon.WeaponLayerCircularPool [WeaponLayerCircularPool])
    (import org.allbinary.game.score.NoScoreable [NoScoreable])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (BasicProjectileWeaponPart animationInterface AllBinaryLayer.NULL_ALLBINARY_LAYER weaponLayerCircularStaticPool WeaponProperties.NULL_WEAPON_PROPERTIES (NoScoreable.getInstance) RelativeRelationship.NULL_RELATIVE_RELATIONSHIP)))
  (defn __init__ [self #^ Animation animationInterface #^ AllBinaryLayer sourceLayerInterface #^ WeaponLayerCircularPool weaponLayerCircularStaticPool #^ WeaponProperties weaponProperties #^ ScoreableInterface scoreableInterface #^ RelativeRelationship relativeRelationship]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.layer.weapon.WeaponLayerCircularPool [WeaponLayerCircularPool])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ animationInterface sourceLayerInterface weaponProperties scoreableInterface relativeRelationship))
    (__class__._init_fields self)
    (setv self.weaponLayerCircularStaticPool weaponLayerCircularStaticPool)
    None)
  (defn processScore [self #^ AllBinaryLayerManager allbinaryLayerManager #^ int angle #^ int otherAngle #^ WeaponProperties weaponProperties #^ ScoreableInterface scoreableInterface]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.layer.weapon.WeaponLayer [WeaponLayer])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv weaponLayer (self.weaponLayerCircularStaticPool.getInstanceWeaponLayer (self.getOwnerLayerInterface) (self.relativeRelationship.getX) (self.relativeRelationship.getY) (self.relativeRelationship.getZ) angle otherAngle weaponProperties scoreableInterface))
    (allbinaryLayerManager.append weaponLayer)
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.layer.weapon.WeaponLayer import WeaponLayer
; from org.allbinary.game.layer.weapon.WeaponLayerCircularPool import WeaponLayerCircularPool
; from org.allbinary.game.score.NoScoreable import NoScoreable
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.graphics.RelativeRelationship import RelativeRelationship
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

