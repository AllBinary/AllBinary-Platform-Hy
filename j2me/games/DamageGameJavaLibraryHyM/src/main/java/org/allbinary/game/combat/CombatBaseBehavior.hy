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
; package org.allbinary.game.combat
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CombatBaseBehavior []
  (setv #^ CombatBaseBehavior NULL_COMBAT_BEHAVIOR None)
  (defn _init_fields [self]
    (when (not-in "damageableBaseBehavior" (vars self))
      (setv self.damageableBaseBehavior None))
    (when (not-in "destroyableBaseBehavior" (vars self))
      (setv self.destroyableBaseBehavior None))
    (when (not-in "readyForExplosion" (vars self))
      (setv self.readyForExplosion False))
    None)
  (defn __init__ [self #^ DamageableBaseBehavior damageableBaseBehavior #^ DestroyableBaseBehavior destroyableBaseBehavior]
    (import org.allbinary.game.combat.damage.DamageableBaseBehavior [DamageableBaseBehavior])
    (import org.allbinary.game.combat.destroy.DestroyableBaseBehavior [DestroyableBaseBehavior])
    (__class__._init_fields self)
    (setv self.damageableBaseBehavior damageableBaseBehavior)
    (setv self.destroyableBaseBehavior destroyableBaseBehavior)
    None)
  (defn getDamageableBaseBehavior [self]
    (import org.allbinary.game.combat.damage.DamageableBaseBehavior [DamageableBaseBehavior])
    (return self.damageableBaseBehavior))
  (defn getDestroyableBaseBehavior [self]
    (import org.allbinary.game.combat.destroy.DestroyableBaseBehavior [DestroyableBaseBehavior])
    (return self.destroyableBaseBehavior))
  (defn isReadyForExplosion [self]
    (return self.readyForExplosion))
  (defn setReadyForExplosion [self #^ bool readyForExplosion]
    (setv self.readyForExplosion readyForExplosion)
    None))

; from org.allbinary.game.combat.damage.DamageableBaseBehavior import DamageableBaseBehavior
; from org.allbinary.game.combat.destroy.DestroyableBaseBehavior import DestroyableBaseBehavior
(defn _CombatBaseBehavior_NULL_COMBAT_BEHAVIOR []
  (import org.allbinary.game.combat.damage.DamageableBaseBehavior [DamageableBaseBehavior])
  (import org.allbinary.game.combat.destroy.DestroyableBaseBehavior [DestroyableBaseBehavior])
  (return (CombatBaseBehavior (DamageableBaseBehavior.getInstance) (DestroyableBaseBehavior.getInstance))))

(lazy_static CombatBaseBehavior "NULL_COMBAT_BEHAVIOR" _CombatBaseBehavior_NULL_COMBAT_BEHAVIOR)

