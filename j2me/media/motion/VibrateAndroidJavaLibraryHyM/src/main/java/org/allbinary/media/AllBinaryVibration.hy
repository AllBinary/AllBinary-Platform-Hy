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
; package org.allbinary.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.AllBinaryVibrationME [AllBinaryVibrationME])
(defclass [java_inherited_overloads] AllBinaryVibration [AllBinaryVibrationME]
  (setv #^ AllBinaryVibrationME VIBRATION None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "vibrator" None))
    None)
  (defn _init_fields [self]
    (import android.content.Context [Context])
    (import android.os.Vibrator [Vibrator])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (setv self.vibrator (. (ResourceUtil.getInstance) (getContext) (getSystemService Context.VIBRATOR_SERVICE)))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AllBinaryVibration.VIBRATION))
  (defn [staticmethod] init []
    (import org.allbinary.media.AllBinaryNoVibration [AllBinaryNoVibration])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (if (= (int (. (GameConfigurationCentral.getInstance) VIBRATION (getValue))) 0)
      (setv AllBinaryVibration.VIBRATION AllBinaryNoVibration.NO_VIBRATION)
      (setv AllBinaryVibration.VIBRATION (AllBinaryVibration)))
    None)
  (defn vibrate [self #^ int duration #^ int type_ #^ int volume]
    (self.vibrator.vibrate duration)
    None))

; from android.content.Context import Context
; from android.os.Vibrator import Vibrator
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
(defn _AllBinaryVibration_VIBRATION []
  (import org.allbinary.media.AllBinaryNoVibration [AllBinaryNoVibration])
  (return AllBinaryNoVibration.NO_VIBRATION))

(lazy_static AllBinaryVibration "VIBRATION" _AllBinaryVibration_VIBRATION)

