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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicWeaponPartCircularPool []
  (setv #^ BasicWeaponPartCircularPool NULL_BASIC_WEAPON_PART_CIRCULAR_POOL None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.basicWeaponPart BasicWeaponPart.NULL_BASIC_WEAPON_PART)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ BasicWeaponPartFactoryInterface basicWeaponPartFactoryInterface]
    (setv self.basicWeaponPart (basicWeaponPartFactoryInterface.getInstance))
    None)
  (defn getInstance [self #^ AllBinaryLayer sourceLayerInterface #^ WeaponProperties weaponProperties #^ ScoreableInterface scoreableInterface #^ RelativeRelationship relativeRelationship]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.graphics.RelativeRelationship [RelativeRelationship])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (with [(java_monitor self.lockObject)]
      (self.basicWeaponPart.init sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)
      (return self.basicWeaponPart))
    None))

; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.graphics.RelativeRelationship import RelativeRelationship
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.thread.SynchObject import SynchObject
(import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
(defn _BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL []
  (return (BasicWeaponPartCircularPool)))

(lazy_static BasicWeaponPartCircularPool "NULL_BASIC_WEAPON_PART_CIRCULAR_POOL" _BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL)

