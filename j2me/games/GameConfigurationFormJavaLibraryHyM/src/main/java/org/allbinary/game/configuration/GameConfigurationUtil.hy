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
; package org.allbinary.game.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameConfigurationUtil []
  (setv #^ GameConfigurationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.GAUGE_UPDATE "Gauge Update: ")
    (setv self.FROM " from: ")
    (setv self.TO " to: ")
    (setv self.COMPETITION_VALUE 1)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameConfigurationUtil.instance))
  (defn change [self #^ GameOptionsForm gameOptionsForm #^ GameConfigurationGauge gauge]
    (import org.allbinary.game.configuration.GameConfigurationSingleton [GameConfigurationSingleton])
    (self.update gauge)
    (setv gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
    (setv gameConfiguration (gameConfigurationSingleton.getInstanceByName (gauge.getLabel)))
    (self.updateChallange gameOptionsForm gameConfiguration)
    None)
  (defn update [self #^ GameConfigurationGauge gauge]
    (import org.allbinary.game.configuration.GameConfigurationSingleton [GameConfigurationSingleton])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
    (setv gameConfiguration (gameConfigurationSingleton.getInstanceByName (gauge.getLabel)))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv value (smallIntegerSingletonFactory.getAt (+ (gauge.getValue) (int (gameConfiguration.getMinValue)))))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.GAUGE_UPDATE)
    (stringBuffer.append (gameConfiguration.getName))
    (stringBuffer.append self.FROM)
    (stringBuffer.appendint (int (gameConfiguration.getValue)))
    (stringBuffer.append self.TO)
    (stringBuffer.appendint (int value))
    (self.logUtil.putF (str stringBuffer) self self.commonStrings.UPDATE)
    (gameConfiguration.setValue value)
    None)
  (defn setDefault [self #^ GameConfigurationGauge gauge]
    (import org.allbinary.game.configuration.GameConfigurationSingleton [GameConfigurationSingleton])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
    (setv gameConfiguration (gameConfigurationSingleton.getInstanceByName (gauge.getLabel)))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Gauge Default: ")
    (stringBuffer.append (gameConfiguration.getName))
    (stringBuffer.append self.TO)
    (stringBuffer.appendint (int (gameConfiguration.getDefaultValue)))
    (self.logUtil.putF (str stringBuffer) self "setDefault")
    (gauge.setValue (if (and (<= (setx _jw (- (int (gameConfiguration.getDefaultValue)) (int (gameConfiguration.getMinValue)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (gameConfiguration.setValue (gameConfiguration.getDefaultValue))
    None)
  (defn updateChallange [self #^ GameOptionsForm gameOptionsForm #^ GameConfiguration gameConfiguration]
    (import org.allbinary.game.configuration.GameConfigurationSingleton [GameConfigurationSingleton])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.game.configuration.GameConfigurationGauge [GameConfigurationGauge])
    (import javax.microedition.lcdui.Item [Item])
    (setv gameConfigurationSingleton (GameConfigurationSingleton.getInstance))
    (setv gameConfigurationCentral (GameConfigurationCentral.getInstance))
    (when (is gameConfiguration gameConfigurationCentral.CHALLENGE_LEVEL)
      (self.logUtil.putF self.commonStrings.START self "updateChallange")
      (gameConfigurationCentral.COLLIDE_DAMAGE.setValue (gameConfiguration.getValue))
      (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.setValue (gameConfiguration.getValue))
      (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.setValue (gameConfiguration.getValue))
      (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setValue (gameConfiguration.getValue))
      (setv size (gameOptionsForm.size))
      (for [index (range 0 size)]
        (setv item (gameOptionsForm.get index))
        (when (isinstance item GameConfigurationGauge)
          (setv gauge item)
          (setv name (item.getLabel))
          (setv nextGameConfiguration (gameConfigurationSingleton.getInstanceByName name))
          (cond
            (is nextGameConfiguration gameConfigurationCentral.COLLIDE_DAMAGE)
              (gauge.setValue (if (and (<= (setx _jw (- (int (gameConfigurationCentral.COLLIDE_DAMAGE.getValue)) (int (gameConfiguration.getMinValue)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (is nextGameConfiguration gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL)
              (gauge.setValue (if (and (<= (setx _jw (- (int (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue)) (int (gameConfiguration.getMinValue)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (is nextGameConfiguration gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL)
              (gauge.setValue (if (and (<= (setx _jw (- (int (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue)) (int (gameConfiguration.getMinValue)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (is nextGameConfiguration gameConfigurationCentral.SPEED_CHALLENGE_LEVEL)
              (gauge.setValue (if (and (<= (setx _jw (- (int (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue)) (int (gameConfiguration.getMinValue)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))))
    None)
  (defn updateCompetitionValue [self]
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (self.logUtil.putF self.commonStrings.START self "updateCompetitionValue")
    (setv gameConfigurationCentral (GameConfigurationCentral.getInstance))
    (setv self.COMPETITION_VALUE (if (and (<= (setx _jw (+ (int (gameConfigurationCentral.COLLIDE_DAMAGE.getValue)) (int (gameConfigurationCentral.ATTACK_CHALLENGE_LEVEL.getValue)) (int (gameConfigurationCentral.DURABILITY_CHALLENGE_LEVEL.getValue)) (int (gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.getValue)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.COMPETITION_VALUE (>> (int self.COMPETITION_VALUE) (& (int 2) 31)))
    None)
  (defn getCompetitionValue [self]
    (return self.COMPETITION_VALUE)))

; from javax.microedition.lcdui.Item import Item
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _GameConfigurationUtil_instance []
  (return (GameConfigurationUtil)))

(lazy_static GameConfigurationUtil "instance" _GameConfigurationUtil_instance)

