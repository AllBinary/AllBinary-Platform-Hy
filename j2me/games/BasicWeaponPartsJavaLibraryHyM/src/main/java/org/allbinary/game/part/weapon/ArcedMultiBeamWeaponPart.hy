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
(defclass [java_inherited_overloads] ArcedMultiBeamWeaponPart [BasicWeaponPart]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "weaponLayerCircularStaticPool" None))
    (. (vars self) (setdefault "total" 0))
    (. (vars self) (setdefault "TOTAL_ANGLE" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (when (not-in "weaponLayerCircularStaticPool" (vars self))
      (setv self.weaponLayerCircularStaticPool None))
    (when (not-in "total" (vars self))
      (setv self.total 0))
    (setv self.TOTAL_ANGLE (. (AngleFactory.getInstance) TOTAL_ANGLE))
    None)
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
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv increment (- (% (+ (int (java_idiv (if (and (<= (setx _jw (- self.total 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.TOTAL_ANGLE)) 32768) 65536) 32768))
    (setv minAngle (- (% (+ (int (- angle (>> (int (if (and (<= (setx _jw (* increment self.total)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int 1) 31)))) 32768) 65536) 32768))
    (setv next 0)
    (setv weaponLayer None)
    (for [index (range 0 self.total)]
      (setv weaponLayer (self.weaponLayerCircularStaticPool.getInstanceWeaponLayer (self.getOwnerLayerInterface) (self.relativeRelationship.getX) (self.relativeRelationship.getY) 0 (+ minAngle increment) otherAngle weaponProperties scoreableInterface))
      (allbinaryLayerManager.append weaponLayer)
      (setv next (if (and (<= (setx _jw (+ next increment)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.layer.weapon.WeaponLayer import WeaponLayer
; from org.allbinary.game.layer.weapon.WeaponLayerCircularPool import WeaponLayerCircularPool
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.graphics.RelativeRelationship import RelativeRelationship
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.math.AngleFactory import AngleFactory

