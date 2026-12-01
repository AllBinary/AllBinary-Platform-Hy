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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.animation.VectorBaseRotationAnimation [VectorBaseRotationAnimation])
(defclass [java_inherited_overloads] VectorRotationAnimation [VectorBaseRotationAnimation]
  (defn __init__ [self currentPoints basicColor animationBehavior]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (. (super) (__init__ (AngleInfo.getInstance (- (% (+ (int (java_divide (. (AngleFactory.getInstance) TOTAL_ANGLE) (len currentPoints))) 32768) 65536) 32768)) currentPoints basicColor animationBehavior))
    (self.angleInfo.adjustAngle (self.getFrame))
    None)
  (defn setFrameByDirection [self direction]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.math.Angle [Angle])
    (setv angle (self.directionUtil.getFrameAngle direction))
    (self.adjustFrameToAngle angle)
    None)
  (defn setFrameToAngle [self angle]
    (import org.allbinary.math.Angle [Angle])
    (self.adjustFrameToAngle angle)
    None)
  (defn setFrame [self index]
    (java_super_call (super) "setFrame" index)
    (self.angleInfo.adjustAngle (self.getFrame))
    None)
  (defn adjustFrame [self newAngle]
    (self.setFrame (self.frameUtil.getFrameForAngle newAngle (int (. (self.angleInfo.getAngleIncrementInfo) (getAngleIncrement)))))
    None)
  (defn adjustFrameToAngle [self newAngle]
    (import org.allbinary.math.Angle [Angle])
    (self.adjustFrame (newAngle.getValue))
    None))

; from org.allbinary.direction.Direction import Direction
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo

