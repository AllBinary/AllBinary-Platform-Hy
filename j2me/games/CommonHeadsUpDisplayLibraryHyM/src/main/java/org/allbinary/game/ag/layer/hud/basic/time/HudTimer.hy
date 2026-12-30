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
; package org.allbinary.game.ag.layer.hud.basic.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass HudTimer []
  (defn _init_fields [self]
    (import org.allbinary.logic.math.PrimitiveLongSingleton [PrimitiveLongSingleton])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (setv self.startTime (- 1))
    (when (not-in "hundredthTime" (vars self))
      (setv self.hundredthTime 0))
    (when (not-in "maxTime" (vars self))
      (setv self.maxTime 0))
    (when (not-in "modifier" (vars self))
      (setv self.modifier 0))
    (setv self.hundrethsString (. (PrimitiveLongSingleton.getInstance) ZERO))
    (setv self.totalDigits 1)
    (when (not-in "primitiveLongUtil" (vars self))
      (setv self.primitiveLongUtil None))
    (setv self.MAX ["L" "O" "L"])
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    None)
  (defn __init__ [self #^ int maxTime]
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (__class__._init_fields self)
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen maxTime))
    (setv self.maxTime maxTime)
    None)
  (defn start [self]
    (setv self.hundredthTime 0)
    (setv self.startTime self.gameTickTimeDelayHelper.startTime)
    None)
  (defn get [self]
    (return self.hundredthTime))
  (defn update [self]
    (setv lastLowerTime self.hundredthTime)
    (setv currentTime (if (and (<= (setx _jw (- (+ self.modifier self.gameTickTimeDelayHelper.startTime) self.startTime)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (when (< currentTime 0)
      (setv currentTime 0))
    (setv self.hundredthTime (java_ldiv currentTime 100))
    (cond
      (>= self.hundredthTime self.maxTime)
        (when (> self.startTime 0)
          (setv self.hundrethsString self.MAX))
      (!= lastLowerTime self.hundredthTime)
        (do
          (setv self.hundrethsString (self.primitiveLongUtil.getCharArray (if (and (<= (setx _jw self.hundredthTime) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (setv self.totalDigits (self.primitiveLongUtil.getCurrentTotalDigits))))
    None)
  (defn reduce [self #^ int value]
    (setv self.modifier (if (and (<= (setx _jw (- self.modifier value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    None)
  (defn add [self #^ int value]
    (setv self.modifier (if (and (<= (setx _jw (+ self.modifier value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    None)
  (defn getTimeChars [self]
    (return self.hundrethsString))
  (defn getCurrentTotalDigits [self]
    (return self.totalDigits)))

; from org.allbinary.logic.math.PrimitiveLongSingleton import PrimitiveLongSingleton
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory

