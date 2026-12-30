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
; package org.allbinary.input.automation.module.game.skill
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameSkillType []
  (setv #^ GameSkillType MANA None)
  (setv #^ GameSkillType REPLENISH None)
  (setv #^ GameSkillType TIMED None)
  (setv #^ GameSkillType ATTACK None)
  (setv #^ GameSkillType TRANSPORT None)
  (defn _init_fields [self]
    (setv self.SPELL_GAME_SKILL_TYPE "SpellGameSkillType: ")
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ str name]
    (__class__._init_fields self)
    (self.setName name)
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn toString [self]
    (return (+ (if (is-not self.SPELL_GAME_SKILL_TYPE None) self.SPELL_GAME_SKILL_TYPE "null") (if (is-not (setx _js (self.getName)) None) _js "null"))))
  (defn __str__ [self]
    (return (self.toString))))

(defn _GameSkillType_MANA []
  (return (GameSkillType "Mana")))

(lazy_static GameSkillType "MANA" _GameSkillType_MANA)
(defn _GameSkillType_REPLENISH []
  (return (GameSkillType "Replenish")))

(lazy_static GameSkillType "REPLENISH" _GameSkillType_REPLENISH)
(defn _GameSkillType_TIMED []
  (return (GameSkillType "Timed")))

(lazy_static GameSkillType "TIMED" _GameSkillType_TIMED)
(defn _GameSkillType_ATTACK []
  (return (GameSkillType "Attack")))

(lazy_static GameSkillType "ATTACK" _GameSkillType_ATTACK)
(defn _GameSkillType_TRANSPORT []
  (return (GameSkillType "Transport")))

(lazy_static GameSkillType "TRANSPORT" _GameSkillType_TRANSPORT)

