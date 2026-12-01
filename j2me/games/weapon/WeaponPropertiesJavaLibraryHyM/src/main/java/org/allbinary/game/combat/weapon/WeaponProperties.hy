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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.combat.weapon.SimpleWeaponProperties [SimpleWeaponProperties])
(defclass [java_inherited_overloads] WeaponProperties [SimpleWeaponProperties]
  (setv #^ WeaponProperties NULL_WEAPON_PROPERTIES None)
  (setv #^ bool messageSent False)
  (setv #^ str DAMAGE "Damage: ")
  (setv #^ str RANGE "Range: ")
  (setv #^ str RELOAD "Reload: ")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "reloadTime" 0))
    (. (vars self) (setdefault "targetingTime" 0))
    (. (vars self) (setdefault "speed" None))
    (. (vars self) (setdefault "MAX" 0))
    (. (vars self) (setdefault "ZERO" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (when (not-in "reloadTime" (vars self))
      (setv self.reloadTime 0))
    (when (not-in "targetingTime" (vars self))
      (setv self.targetingTime 0))
    (setv self.speed BasicDecimal.ZERO_BIGDECIMAL)
    (setv self.MAX 10240)
    (setv self.ZERO 0)
    None)
  (defn __init__ [self reloadTime targetingTime speed damage dissipation]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (. (super) (__init__))
    (__class__._init_fields self)
    (when (and (< speed self.MAX) (!= speed 0) (not WeaponProperties.messageSent))
      (setv MESSAGE "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ")
      (setv commonStrings (CommonStrings.getInstance))
      (PreLogUtil.put (str (. (StringMaker) (append MESSAGE) (appendlong speed))) self commonStrings.CONSTRUCTOR)
      (setv WeaponProperties.messageSent True))
    (self.setReloadTime reloadTime)
    (self.setTargetingTime targetingTime)
    (self.setDamage damage)
    (self.setDissipation dissipation)
    (self.setSpeed (BasicDecimal speed))
    (when (!= dissipation self.ZERO)
      (setv unscaledDamage (* (self.speed.getUnscaled) damage))
      (setv scaledDissipation (* dissipation (self.speed.getScaledFactorValue)))
      (setv value (int (/ unscaledDamage scaledDissipation)))
      (self.setRange (int (/ (* value 9) 10))))
    None)
  (defn setReloadTime [self reloadTime]
    (setv self.reloadTime reloadTime)
    None)
  (defn getReloadTime [self]
    (return self.reloadTime))
  (defn setTargetingTime [self targetingTime]
    (setv self.targetingTime targetingTime)
    None)
  (defn getTargetingTime [self]
    (return self.targetingTime))
  (defn getSpeed [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.speed))
  (defn setSpeed [self speed]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (setv self.speed speed)
    None)
  (defn getDamageI [self range]
    (return (- (self.getDamage) (java_divide (* (self.getDissipation) range) (self.speed.getScaled)))))
  (defn toStringArray [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv index 0)
    (setv stringArray (* [None] 3))
    (setv stringBuffer (StringMaker))
    (setv (get stringArray (- (setx index (+ index 1)) 1)) (str (. (stringBuffer.append WeaponProperties.DAMAGE) (appendint (int (self.getDamage))))))
    (stringBuffer.delete 0 (stringBuffer.length))
    (setv (get stringArray (- (setx index (+ index 1)) 1)) (str (. (stringBuffer.append WeaponProperties.RANGE) (appendint (int (self.getRange))))))
    (stringBuffer.delete 0 (stringBuffer.length))
    (setv (get stringArray (- (setx index (+ index 1)) 1)) (str (. (stringBuffer.append WeaponProperties.RELOAD) (appendlong (self.getReloadTime)))))
    (return stringArray))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append WeaponProperties.DAMAGE) (appendint (int (self.getDamage))))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (. (stringBuffer.append WeaponProperties.RANGE) (appendint (int (self.getRange))))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (. (stringBuffer.append WeaponProperties.RELOAD) (appendlong (self.getReloadTime)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _WeaponProperties_NULL_WEAPON_PROPERTIES []
  (return (WeaponProperties 0 0 0 0 (- (% (+ (int 0) 32768) 65536) 32768))))

(lazy_static WeaponProperties "NULL_WEAPON_PROPERTIES" _WeaponProperties_NULL_WEAPON_PROPERTIES)

