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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameSkill []
  (setv #^ HashMap hashMap None)
  (defn _init_fields [self]
    (when (not-in "gameSkillType" (vars self))
      (setv self.gameSkillType None))
    (when (not-in "extra" (vars self))
      (setv self.extra None))
    (when (not-in "time" (vars self))
      (setv self.time 0))
    (when (not-in "vector" (vars self))
      (setv self.vector None))
    (setv self.GAME_SKILL_LABEL "GameSkill: ")
    (setv self.EXTRA_LABEL "Extra: ")
    (setv self.TIME_LABEL "Time: ")
    None)
  (defn __init__ [self #^ GameSkillType gameSkillType #^ str extra #^ int time]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (__class__._init_fields self)
    (self.setGameSkillType gameSkillType)
    (self.setExtra extra)
    (self.setTime time)
    (setv self.vector (BasicArrayListD))
    (GameSkill.hashMap.put (str (. (StringMaker) (append (. (self.getGameSkillType) (getName))) (append (. (CommonSeps.getInstance) SPACE)) (append extra))) self)
    None)
  (defn getGameSkillType [self]
    (return self.gameSkillType))
  (defn setGameSkillType [self #^ GameSkillType gameSkillType]
    (setv self.gameSkillType gameSkillType)
    None)
  (defn getExtra [self]
    (return self.extra))
  (defn setExtra [self #^ str extra]
    (setv self.extra extra)
    None)
  (defn getTime [self]
    (return self.time))
  (defn setTime [self #^ int time]
    (setv self.time time)
    None)
  (defn addProperty [self #^ GameSkillPropertyInterface gameSkillPropertyInterface]
    (self.vector.add gameSkillPropertyInterface)
    None)
  (defn getProperties [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.vector))
  (defn [staticmethod] getInstance [#^ GameSkillType gameSkillType #^ str extra]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (return (GameSkill.hashMap.get (str (. (StringMaker) (append (gameSkillType.getName)) (append (. (CommonSeps.getInstance) SPACE)) (append extra))))))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.GAME_SKILL_LABEL)
    (stringBuffer.append (str (self.getGameSkillType)))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append self.EXTRA_LABEL)
    (stringBuffer.append (self.getExtra))
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append self.TIME_LABEL)
    (stringBuffer.appendlong (self.getTime))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _GameSkill_hashMap []
  (import java.util.HashMap [HashMap])
  (import org.allbinary.logic.StdUtil [StdUtil])
  (return (. (StdUtil.getInstance) (createHashMap))))

(lazy_static GameSkill "hashMap" _GameSkill_hashMap)

