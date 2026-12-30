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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
(defclass [java_inherited_overloads] StraightMultiProjectileWeaponPart [BasicWeaponPart]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "weaponLayerCircularStaticPool" None))
    (. (vars self) (setdefault "total" 0))
    (. (vars self) (setdefault "noDecimalTrigTable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.math.NoDecimalTrigTable [NoDecimalTrigTable])
    (when (not-in "weaponLayerCircularStaticPool" (vars self))
      (setv self.weaponLayerCircularStaticPool None))
    (when (not-in "total" (vars self))
      (setv self.total 0))
    (setv self.noDecimalTrigTable (NoDecimalTrigTable.getInstance))
    None)
  (defn [staticmethod] createStraightMultiProjectileWeaponPart [#^ Animation animationInterface #^ WeaponLayerCircularPool weaponLayerCircularStaticPool]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.layer.weapon.WeaponLayerCircularPool [WeaponLayerCircularPool])
    (import org.allbinary.game.score.NoScoreable [NoScoreable])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (StraightMultiProjectileWeaponPart animationInterface AllBinaryLayer.NULL_ALLBINARY_LAYER weaponLayerCircularStaticPool 2 WeaponProperties.NULL_WEAPON_PROPERTIES (NoScoreable.getInstance) RelativeRelationship.NULL_RELATIVE_RELATIONSHIP)))
  (defn __init__ [self #^ Animation animationInterface #^ AllBinaryLayer sourceLayerInterface #^ WeaponLayerCircularPool weaponLayerCircularStaticPool #^ int total #^ WeaponProperties weaponProperties #^ ScoreableInterface scoreableInterface #^ RelativeRelationship relativeRelationship]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.layer.weapon.WeaponLayerCircularPool [WeaponLayerCircularPool])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ animationInterface sourceLayerInterface weaponProperties scoreableInterface relativeRelationship))
    (__class__._init_fields self)
    (setv self.total total)
    (setv self.weaponLayerCircularStaticPool weaponLayerCircularStaticPool)
    None)
  (defn processScore [self #^ AllBinaryLayerManager allbinaryLayerManager #^ int angle #^ int otherAngle #^ WeaponProperties weaponProperties #^ ScoreableInterface scoreableInterface]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.layer.weapon.WeaponLayer [WeaponLayer])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv sourceLayerInterface (self.getOwnerLayerInterface))
    (setv reducedWidth (java_divide (* (sourceLayerInterface.getWidth) 8) 10))
    (setv halfWidth (>> (int reducedWidth) (& (int 1) 31)))
    (setv x (self.relativeRelationship.getX))
    (setv y (self.relativeRelationship.getY))
    (setv sine 0)
    (setv beamX 0)
    (setv cosine 0)
    (setv beamY 0)
    (setv weaponLayer None)
    (setv increment (java_idiv reducedWidth (if (and (<= (setx _jw (- self.total 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv next (if (and (<= (setx _jw (- halfWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (for [index (range 0 self.total)]
      (setv sine (int (* next (self.noDecimalTrigTable.sin angle))))
      (setv beamX (if (and (<= (setx _jw (java_ldiv sine self.noDecimalTrigTable.SCALE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv cosine (int (* next (self.noDecimalTrigTable.cos angle))))
      (setv beamY (if (and (<= (setx _jw (- (if (and (<= (setx _jw (java_ldiv cosine self.noDecimalTrigTable.SCALE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv weaponLayer (self.weaponLayerCircularStaticPool.getInstanceWeaponLayer sourceLayerInterface (if (and (<= (setx _jw (+ x beamX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y beamY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0 angle otherAngle weaponProperties scoreableInterface))
      (allbinaryLayerManager.append weaponLayer)
      (setv next (if (and (<= (setx _jw (+ next increment)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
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
; from org.allbinary.math.NoDecimalTrigTable import NoDecimalTrigTable

