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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicWeaponPartCircularPool []
  (setv #^ BasicWeaponPartCircularPool NULL_BASIC_WEAPON_PART_CIRCULAR_POOL None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (setv self.basicWeaponPart BasicWeaponPart.NULL_BASIC_WEAPON_PART)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self basicWeaponPartFactoryInterface]
    (setv self.basicWeaponPart (basicWeaponPartFactoryInterface.getInstance))
    None)
  (defn getInstance [self sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getInstance_unlocked") (__get__ self __class__)) sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)))
    None)
  (defn _getInstance_unlocked [self sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (self.basicWeaponPart.init sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)
    (return self.basicWeaponPart)))

; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.graphics.RelativeRelationship import RelativeRelationship
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
(import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
(defn _BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL []
  (return (BasicWeaponPartCircularPool)))

(lazy_static BasicWeaponPartCircularPool "NULL_BASIC_WEAPON_PART_CIRCULAR_POOL" _BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL)

