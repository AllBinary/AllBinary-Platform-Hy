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
; package org.allbinary.game.combat.weapon
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass SimpleWeaponProperties []
  (defn _init_fields [self]
    (when (not-in "damage" (vars self))
      (setv self.damage 0))
    (when (not-in "dissipation" (vars self))
      (setv self.dissipation 0))
    (when (not-in "range" (vars self))
      (setv self.range 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn set [self #^ SimpleWeaponProperties simpleWeaponProperties]
    (self.setDamage (simpleWeaponProperties.getDamage))
    (self.setDissipation (simpleWeaponProperties.getDissipation))
    (self.setRange (simpleWeaponProperties.getRange))
    None)
  (defn setDamage [self #^ int damage]
    (setv self.damage damage)
    None)
  (defn getDamage [self]
    (return self.damage))
  (defn setDissipation [self #^ int dissipation]
    (setv self.dissipation dissipation)
    None)
  (defn getDissipation [self]
    (return self.dissipation))
  (defn getRange [self]
    (return self.range))
  (defn setRange [self #^ int range]
    (setv self.range range)
    None))


