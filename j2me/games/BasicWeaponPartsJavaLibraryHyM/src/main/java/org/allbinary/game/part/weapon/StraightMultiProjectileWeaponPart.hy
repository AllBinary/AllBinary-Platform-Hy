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
  (defn [staticmethod] createStraightMultiProjectileWeaponPart [animationInterface weaponLayerCircularStaticPool]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.layer.weapon.WeaponLayerCircularPool [WeaponLayerCircularPool])
    (import org.allbinary.game.score.NoScoreable [NoScoreable])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (StraightMultiProjectileWeaponPart animationInterface AllBinaryLayer.NULL_ALLBINARY_LAYER weaponLayerCircularStaticPool 2 WeaponProperties.NULL_WEAPON_PROPERTIES (NoScoreable.getInstance) RelativeRelationship.NULL_RELATIVE_RELATIONSHIP)))
  (defn __init__ [self animationInterface sourceLayerInterface weaponLayerCircularStaticPool total weaponProperties scoreableInterface relativeRelationship]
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
  (defn processScore [self allbinaryLayerManager angle otherAngle weaponProperties scoreableInterface]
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
    (setv increment (int (/ reducedWidth (- self.total 1))))
    (setv next (- halfWidth))
    (for [index (range 0 self.total)]
      (setv sine (int (* next (self.noDecimalTrigTable.sin angle))))
      (setv beamX (int (java_divide sine self.noDecimalTrigTable.SCALE)))
      (setv cosine (int (* next (self.noDecimalTrigTable.cos angle))))
      (setv beamY (- (int (java_divide cosine self.noDecimalTrigTable.SCALE))))
      (setv weaponLayer (self.weaponLayerCircularStaticPool.getInstanceWeaponLayer sourceLayerInterface (+ x beamX) (+ y beamY) 0 angle otherAngle weaponProperties scoreableInterface))
      (allbinaryLayerManager.append weaponLayer)
      (+= next increment))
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

