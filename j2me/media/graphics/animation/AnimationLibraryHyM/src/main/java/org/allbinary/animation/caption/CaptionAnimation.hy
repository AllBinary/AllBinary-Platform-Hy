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
; package org.allbinary.animation.caption
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.Animation [Animation])
(defclass [java_inherited_overloads] CaptionAnimation [Animation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "overlayAnimationInterface" None))
    (. (vars self) (setdefault "captionDx" 0))
    (. (vars self) (setdefault "captionDy" 0))
    (. (vars self) (setdefault "dx" 0))
    (. (vars self) (setdefault "dy" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    (when (not-in "overlayAnimationInterface" (vars self))
      (setv self.overlayAnimationInterface None))
    (when (not-in "captionDx" (vars self))
      (setv self.captionDx 0))
    (when (not-in "captionDy" (vars self))
      (setv self.captionDy 0))
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    None)
  (defn __init__ [self #^ Animation animationInterface #^ Animation overlayAnimationInterface #^ int captionDx #^ int captionDy #^ int dx #^ int dy]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.animationInterface animationInterface)
    (setv self.overlayAnimationInterface overlayAnimationInterface)
    (setv self.captionDx captionDx)
    (setv self.captionDy captionDy)
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn nextFrame [self]
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintXY graphics (if (and (<= (setx _jw (+ x self.captionDx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.captionDy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (self.overlayAnimationInterface.paintXY graphics (if (and (<= (setx _jw (+ x self.captionDx self.dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.captionDy self.dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintThreedXYZ graphics (if (and (<= (setx _jw (+ x self.captionDx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.captionDy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) z)
    (self.overlayAnimationInterface.paintThreedXYZ graphics (if (and (<= (setx _jw (+ x self.captionDx self.dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.captionDy self.dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) z)
    None))

; from javax.microedition.lcdui.Graphics import Graphics

