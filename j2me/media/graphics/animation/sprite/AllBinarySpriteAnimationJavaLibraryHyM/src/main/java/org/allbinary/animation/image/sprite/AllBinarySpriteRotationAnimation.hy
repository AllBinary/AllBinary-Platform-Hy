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
; package org.allbinary.animation.image.sprite
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.animation.image.sprite.HackRotationSpriteIndexedAnimation [HackRotationSpriteIndexedAnimation])
(defclass [java_inherited_overloads] AllBinarySpriteRotationAnimation [HackRotationSpriteIndexedAnimation]
  (defn __init__ [self sprite image animationBehavior]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (. (super) (__init__ sprite image (AngleInfo.getInstance (- (% (+ (int (java_divide (. (AngleFactory.getInstance) TOTAL_ANGLE) (sprite.getRawFrameCount))) 32768) 65536) 32768)) animationBehavior))
    (self.angleInfo.adjustAngle (self.sprite.getFrame))
    None)
  (defn nextRotation [self]
    (self.sprite.nextFrame)
    (self.angleInfo.adjustAngle (self.sprite.getFrame))
    None)
  (defn previousRotation [self]
    (self.sprite.prevFrame)
    (self.angleInfo.adjustAngle (self.sprite.getFrame))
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
    (self.sprite.setFrame index)
    (self.angleInfo.adjustAngle (self.getFrame))
    None)
  (defn adjustFrameToAngle [self angle]
    (import org.allbinary.math.Angle [Angle])
    (self.adjustFrame (angle.getValue))
    None)
  (defn adjustFrame [self angle]
    (self.setFrame (self.frameUtil.getFrameForAngle angle (int (. (self.angleInfo.getAngleIncrementInfo) (getAngleIncrement)))))
    None))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.math.Angle import Angle
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo

