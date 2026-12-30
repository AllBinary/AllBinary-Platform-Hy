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
; package org.allbinary.game.ag.ai.tactical
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] LurchAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "currentRelativeAngle" 0))
    (. (vars self) (setdefault "currentSpeed" 0))
    None)
  (defn _init_fields [self]
    (setv self.currentRelativeAngle 0)
    (when (not-in "currentSpeed" (vars self))
      (setv self.currentSpeed 0))
    None)
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (if (= self.currentSpeed (- 1))
      (setv self.currentSpeed 5)
      (setv self.currentSpeed (- 1)))
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv x (ownerLayerInterface.getXP))
    (when (<= (- (ownerLayerInterface.getXP) self.currentSpeed) 0)
      (self.reverse)
      (self.drop))
    (when (> (+ (ownerLayerInterface.getX2) self.currentSpeed) (. (DisplayInfoSingleton.getInstance) (getLastWidth)))
      (self.reverse)
      (self.accelerate)
      (self.drop))
    (cond
      (= self.currentRelativeAngle 0)
        (setv x (if (and (<= (setx _jw (+ x self.currentSpeed)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (= self.currentRelativeAngle 180)
        (setv x (if (and (<= (setx _jw (- x self.currentSpeed)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (ownerLayerInterface.setPosition x (ownerLayerInterface.getYP) (ownerLayerInterface.getZP))
    (cond
      (= self.currentRelativeAngle 0)
        (java_super_call (super) "processKeyAI" Canvas.KEY_NUM0)
      (= self.currentRelativeAngle 180)
        (java_super_call (super) "processKeyAI" Canvas.KEY_POUND))
    None)
  (defn reverse [self]
    (cond
      (= self.currentRelativeAngle 180)
        (setv self.currentRelativeAngle 0)
      (= self.currentRelativeAngle 0)
        (setv self.currentRelativeAngle 180))
    None)
  (defn accelerate [self]
    (when (< self.currentSpeed 20)
      (setv self.currentSpeed (if (!= self.currentSpeed 2147483647) (+ self.currentSpeed 1) (- 2147483648))))
    None)
  (defn drop [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv ownerLayerInterface (self.getOwnerLayerInterface))
    (setv y (ownerLayerInterface.getYP))
    (if (> (+ (ownerLayerInterface.getY2) (ownerLayerInterface.getHeight)) (. (DisplayInfoSingleton.getInstance) (getLastHeight)))
      (setv y 0)
      (+= y (+ (ownerLayerInterface.getHeight) 1)))
    (ownerLayerInterface.setPosition (ownerLayerInterface.getXP) y (ownerLayerInterface.getZP))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

