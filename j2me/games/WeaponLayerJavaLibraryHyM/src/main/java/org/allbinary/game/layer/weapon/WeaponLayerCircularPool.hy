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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.layer.AllBinaryLayerCircularPool [AllBinaryLayerCircularPool])
(defclass [java_inherited_overloads] WeaponLayerCircularPool [AllBinaryLayerCircularPool]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getInstanceWeaponLayer [self #^ AllBinaryLayer sourceLayerInterface #^ int x #^ int y #^ int z #^ int angle #^ int otherAngle #^ WeaponProperties weaponProperties #^ ScoreableInterface scoreable]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv weaponLayer (java_super_call (super) "getNextInstance"))
    (weaponLayer.initXYZ x y z)
    (weaponLayer.init sourceLayerInterface angle otherAngle weaponProperties scoreable)
    (return weaponLayer)))

; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

