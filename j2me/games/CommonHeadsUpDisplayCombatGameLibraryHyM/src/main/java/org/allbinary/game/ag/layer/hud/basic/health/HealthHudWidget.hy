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
; package org.allbinary.game.ag.layer.hud.basic.health
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(import org.allbinary.game.health.HealthListenerInterface [HealthListenerInterface])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(defclass [java_inherited_overloads] HealthHudWidget [#* (java_bases BasicHud PaintableInterface HealthListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "healthScale" 0))
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "healthInterface" None))
    (. (vars self) (setdefault "max" 0))
    (. (vars self) (setdefault "xArray" None))
    (. (vars self) (setdefault "gameTickTimeDelayHelper" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "slowBeatTimeDelayHelper" None))
    (. (vars self) (setdefault "mediumBeatTimeDelayHelper" None))
    (. (vars self) (setdefault "fastBeatTimeDelayHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.NoTimeDelayHelper [NoTimeDelayHelper])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (when (not-in "healthScale" (vars self))
      (setv self.healthScale 0))
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    (when (not-in "healthInterface" (vars self))
      (setv self.healthInterface None))
    (when (not-in "max" (vars self))
      (setv self.max 0))
    (when (not-in "xArray" (vars self))
      (setv self.xArray None))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    (setv self.timeDelayHelper NoTimeDelayHelper.SINGLETON)
    (setv self.slowBeatTimeDelayHelper (TimeDelayHelper 1280))
    (setv self.mediumBeatTimeDelayHelper (TimeDelayHelper 640))
    (setv self.fastBeatTimeDelayHelper (TimeDelayHelper 320))
    None)
  (defn __init__ [self #^ Animation animationInterface #^ Health healthInterface #^ int location #^ int direction]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (. (super) (__init__ location direction 2 (. (BasicColorFactory.getInstance) WHITE)))
    (__class__._init_fields self)
    (setv self.animationInterface animationInterface)
    (setv self.healthInterface healthInterface)
    (self.healthInterface.addListener self)
    (setv self.healthScale (+ (java_divide (self.healthInterface.getMaxHealth) 6) 1))
    (self.onHealthChange)
    (setv self.updateMaxWidth (* (healthInterface.getMaxHealth) 16))
    (setv self.updateMaxHeight 16)
    (setv self.xArray (* [0] 30))
    (self.update)
    None)
  (defn update [self]
    (when (is-not self.xArray None)
      (for [index (range 0 (len self.xArray))]
        (self.xArray.__setitem__ index (+ (self.getX) (if (and (<= (setx _jw (* index 16)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
    None)
  (defn setX [self #^ int x]
    (java_super_call (super) "setX" x)
    (self.update)
    None)
  (defn onHealthChange [self]
    (import org.allbinary.time.NoTimeDelayHelper [NoTimeDelayHelper])
    (setv self.max (java_divide (self.healthInterface.getHealth) self.healthScale))
    (setv self.timeDelayHelper NoTimeDelayHelper.SINGLETON)
    (when (and (<= self.max 1) (java_predicate self.healthInterface "isAlive"))
      (setv self.max 1)
      (cond
        (> (- self.healthScale (self.healthInterface.getHealth)) (java_idiv (if (and (<= (setx _jw (* self.healthScale 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 3))
          (setv self.timeDelayHelper self.slowBeatTimeDelayHelper)
        (> (- self.healthScale (self.healthInterface.getHealth)) (java_idiv self.healthScale 3))
          (setv self.timeDelayHelper self.mediumBeatTimeDelayHelper)
        True
          (setv self.timeDelayHelper self.fastBeatTimeDelayHelper)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (for [index (range 0 self.max)]
      (when (self.timeDelayHelper.isTime self.gameTickTimeDelayHelper.startTime)
        (self.animationInterface.paintXY graphics (get self.xArray index) (self.getY))))
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.game.health.Health import Health
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.NoTimeDelayHelper import NoTimeDelayHelper
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

