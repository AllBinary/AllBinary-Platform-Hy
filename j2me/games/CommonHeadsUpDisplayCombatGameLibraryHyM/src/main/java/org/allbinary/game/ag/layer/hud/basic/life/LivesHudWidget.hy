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
; package org.allbinary.game.ag.layer.hud.basic.life
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(defclass [java_inherited_overloads] LivesHudWidget [#* (java_bases BasicHud PaintableInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lifeInterface" None))
    (. (vars self) (setdefault "xArray" None))
    (. (vars self) (setdefault "animationInterface" None))
    None)
  (defn _init_fields [self]
    (when (not-in "lifeInterface" (vars self))
      (setv self.lifeInterface None))
    (when (not-in "xArray" (vars self))
      (setv self.xArray None))
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    None)
  (defn __init__ [self #^ Animation animationInterface #^ Life lifeInterface #^ int location #^ int direction]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.ag.life.Life [Life])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (. (super) (__init__ location direction 2 (. (BasicColorFactory.getInstance) WHITE)))
    (__class__._init_fields self)
    (setv self.lifeInterface lifeInterface)
    (setv size (int (. (self.getLifeInterface) (getMaxlives))))
    (setv self.xArray (* [0] size))
    (setv self.animationInterface animationInterface)
    (setv self.updateMaxWidth (* (self.lifeInterface.getMaxlives) 16))
    (setv self.updateMaxHeight 16)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "updateMeasurement" graphics)
    (setv maxLives (int (. (self.getLifeInterface) (getMaxlives))))
    (for [index (range 0 maxLives)]
      (self.xArray.__setitem__ index (+ (self.getX) (if (and (<= (setx _jw (* index 16)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (java_super_call (super) "onDisplayChangeEvent" displayChangeEvent)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn setX [self #^ int x]
    (java_super_call (super) "setX" x)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv index (int (. (self.getLifeInterface) (get))))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (self.animationInterface.paintXY graphics (get self.xArray index) (self.getY)))
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getLifeInterface [self]
    (import org.allbinary.game.ag.life.Life [Life])
    (return self.lifeInterface)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.game.ag.life.Life import Life
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent

