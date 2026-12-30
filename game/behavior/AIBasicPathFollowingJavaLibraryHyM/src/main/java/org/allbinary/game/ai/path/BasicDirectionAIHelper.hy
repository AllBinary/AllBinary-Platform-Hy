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
; package org.allbinary.game.ai.path
(import __future__ [annotations])
(import math)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicDirectionAIHelper []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "angleInfo" (vars self))
      (setv self.angleInfo None))
    None)
  (defn __init__ [self #^ str name #^ AngleInfo angleInfo]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.angleInfo angleInfo)
    None)
  (defn turnAI [self #^ int frame]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (setv keyDirection (- 1))
    (setv directionAngle (. (self.angleInfo.getAngleIncrementInfo) (getFrameAngle frame)))
    (setv angle (self.angleInfo.getAngle))
    (setv degrees (abs (if (and (<= (setx _jw (- directionAngle angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (if (< degrees 180)
      (cond
        (> angle directionAngle)
          (setv keyDirection Canvas.LEFT)
        (< angle directionAngle)
          (setv keyDirection Canvas.RIGHT))
      (cond
        (> angle directionAngle)
          (setv keyDirection Canvas.RIGHT)
        (< angle directionAngle)
          (setv keyDirection Canvas.LEFT)))
    (return keyDirection))
  (defn getAIKeyPressed [self #^ int frame]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (setv angle (- (% (+ (int (. (self.angleInfo.getAngleIncrementInfo) (getFrameAngle (int frame)))) 32768) 65536) 32768))
    (if (!= (self.angleInfo.getAngle) angle)
      (return (self.turnAI (int frame)))
      (return Canvas.UP))
    None)
  (defn getAIKeyPressedFromDirection [self #^ Direction geographicMapDirectionData]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.math.AngleIncrementInfo [AngleIncrementInfo])
    (setv keyDirection (- 1))
    (setv angleIncrementInfo (self.angleInfo.getAngleIncrementInfo))
    (setv directionFactory (DirectionFactory.getInstance))
    (cond
      (is geographicMapDirectionData directionFactory.DOWN)
        (setv keyDirection (self.getAIKeyPressed angleIncrementInfo.DOWN_FRAME))
      (is geographicMapDirectionData directionFactory.UP)
        (setv keyDirection (self.getAIKeyPressed angleIncrementInfo.UP_FRAME))
      (is geographicMapDirectionData directionFactory.LEFT)
        (setv keyDirection (self.getAIKeyPressed angleIncrementInfo.LEFT_FRAME))
      (is geographicMapDirectionData directionFactory.RIGHT)
        (setv keyDirection (self.getAIKeyPressed angleIncrementInfo.RIGHT_FRAME)))
    (return keyDirection))
  (defn getAngleInfoP [self]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (return self.angleInfo))
  (defn getName [self]
    (return self.name)))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.math.AngleIncrementInfo import AngleIncrementInfo
; from org.allbinary.math.AngleInfo import AngleInfo

