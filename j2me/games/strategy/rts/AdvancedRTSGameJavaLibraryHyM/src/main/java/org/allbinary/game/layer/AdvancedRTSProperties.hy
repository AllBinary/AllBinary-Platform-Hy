; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass AdvancedRTSProperties []
  (defn _init_fields [self]
    (when (not-in "shakeListener" (vars self))
      (setv self.shakeListener None))
    (when (not-in "vibration" (vars self))
      (setv self.vibration None))
    (when (not-in "duration" (vars self))
      (setv self.duration 0))
    (when (not-in "waypointBehaviorBase" (vars self))
      (setv self.waypointBehaviorBase None))
    None)
  (defn [staticmethod] createPropertiesSimulated []
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.animation.transition.shake.NoShakeAnimationListener [NoShakeAnimationListener])
    (import org.allbinary.media.AllBinaryNoVibration [AllBinaryNoVibration])
    (return (AdvancedRTSProperties NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER AllBinaryNoVibration.NO_VIBRATION 0 (WaypointBehaviorBase))))
  (defn [staticmethod] createProperties []
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.animation.transition.shake.ShakeAnimationListenerFactory [ShakeAnimationListenerFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.media.AllBinaryVibration [AllBinaryVibration])
    (return (AdvancedRTSProperties (ShakeAnimationListenerFactory.getInstance) (AllBinaryVibration.getInstance) (if (and (<= (setx _jw (* (int (. (GameConfigurationCentral.getInstance) VIBRATION (getValue))) 100)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (WaypointBehaviorBase))))
  (defn __init__ [self #^ ShakeAnimationListener shakeListener #^ AllBinaryVibrationME vibration #^ int duration #^ TickableInterface waypointBehaviorBase]
    (import org.allbinary.animation.transition.shake.ShakeAnimationListener [ShakeAnimationListener])
    (import org.allbinary.game.tick.TickableInterface [TickableInterface])
    (import org.allbinary.media.AllBinaryVibrationME [AllBinaryVibrationME])
    (__class__._init_fields self)
    (setv self.shakeListener shakeListener)
    (setv self.vibration vibration)
    (setv self.duration duration)
    (setv self.waypointBehaviorBase waypointBehaviorBase)
    None))

; from org.allbinary.animation.transition.shake.NoShakeAnimationListener import NoShakeAnimationListener
; from org.allbinary.animation.transition.shake.ShakeAnimationListener import ShakeAnimationListener
; from org.allbinary.animation.transition.shake.ShakeAnimationListenerFactory import ShakeAnimationListenerFactory
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.game.tick.TickableInterface import TickableInterface
; from org.allbinary.media.AllBinaryNoVibration import AllBinaryNoVibration
; from org.allbinary.media.AllBinaryVibration import AllBinaryVibration
; from org.allbinary.media.AllBinaryVibrationME import AllBinaryVibrationME

