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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameSpeed []
  (setv #^ GameSpeed instance None)
  (defn getSpeed [self]
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (setv speedGameConfiguration (. (GameConfigurationCentral.getInstance) SPEED))
    (return (if (and (<= (setx _jw (+ (- (int (speedGameConfiguration.getMaxValue)) (int (speedGameConfiguration.getValue))) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getDelay [self]
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (setv speedGameConfiguration (. (GameConfigurationCentral.getInstance) SPEED))
    (return (if (and (<= (setx _jw (* 19 (- (int (speedGameConfiguration.getMaxValue)) (int (speedGameConfiguration.getValue))))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn [staticmethod] getInstance []
    (return GameSpeed.instance)))

(defn _GameSpeed_instance []
  (return (GameSpeed)))

(lazy_static GameSpeed "instance" _GameSpeed_instance)

