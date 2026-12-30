; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.rts.technology
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.layer.RTSInterface [RTSInterface])
(defclass HealthTechnology [RTSInterface]
  (defn _init_fields [self]
    (when (not-in "level" (vars self))
      (setv self.level 0))
    (when (not-in "maxLevel" (vars self))
      (setv self.maxLevel 0))
    None)
  (defn __init__ [self #^ int maxLevel]
    (__class__._init_fields self)
    (setv self.maxLevel maxLevel)
    None)
  (defn isCompleted [self]
    (return False))
  (defn getPercentComplete [self]
    (return 0))
  (defn getLevel [self]
    (return self.level))
  (defn getMaxLevel [self]
    (return self.maxLevel))
  (defn getCost [self]
    (return 0))
  (defn downgrade [self]
    None)
  (defn getDowngradeCost [self]
    (return 0))
  (defn isDowngradeable [self]
    (return False))
  (defn getUpgradeCost [self]
    (return (if (and (<= (setx _jw (* (self.getLevel) (self.getLevel) 1000)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn isUpgradeable [self]
    (if (< (self.getLevel) (self.getMaxLevel))
      (return True)
      (return False))
    None)
  (defn upgrade [self]
    (import org.allbinary.game.rts.technology.UnitTechnologySingletonFactory [UnitTechnologySingletonFactory])
    (setv self.level (if (!= self.level 2147483647) (+ self.level 1) (- 2147483648)))
    (setv unitTechnologySingletonFactory (UnitTechnologySingletonFactory.getInstance))
    (unitTechnologySingletonFactory.setHealth (+ (unitTechnologySingletonFactory.getHealth) (if (and (<= (setx _jw (* (self.getLevel) 100)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn isSelfUpgradeable [self]
    (return False)))


