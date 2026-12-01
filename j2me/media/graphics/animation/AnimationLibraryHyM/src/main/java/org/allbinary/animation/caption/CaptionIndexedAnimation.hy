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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(defclass [java_inherited_overloads] CaptionIndexedAnimation [IndexedAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "movieIndexedAnimationInterface" None))
    (. (vars self) (setdefault "captionDx" 0))
    (. (vars self) (setdefault "captionDy" 0))
    (. (vars self) (setdefault "dx" 0))
    (. (vars self) (setdefault "dy" 0))
    (. (vars self) (setdefault "time" 0))
    (. (vars self) (setdefault "END_EVENT" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "player" None))
    None)
  (defn _init_fields [self]
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    (when (not-in "movieIndexedAnimationInterface" (vars self))
      (setv self.movieIndexedAnimationInterface None))
    (when (not-in "captionDx" (vars self))
      (setv self.captionDx 0))
    (when (not-in "captionDy" (vars self))
      (setv self.captionDy 0))
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    (when (not-in "time" (vars self))
      (setv self.time 0))
    (when (not-in "END_EVENT" (vars self))
      (setv self.END_EVENT None))
    (when (not-in "timeDelayHelper" (vars self))
      (setv self.timeDelayHelper None))
    (when (not-in "player" (vars self))
      (setv self.player None))
    None)
  (defn __init__ [self animationInterface movieIndexedAnimationInterface player captionDx captionDy dx dy time animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.animationInterface animationInterface)
    (setv self.movieIndexedAnimationInterface movieIndexedAnimationInterface)
    (setv self.captionDx captionDx)
    (setv self.captionDy captionDy)
    (setv self.dx dx)
    (setv self.dy dy)
    (setv self.time time)
    (setv self.END_EVENT (AllBinaryEventObject self))
    (setv timePerFrame (int (/ self.time (self.getSize))))
    (setv self.timeDelayHelper (TimeDelayHelper timePerFrame))
    (setv self.player player)
    (self.player.start)
    None)
  (defn nextFrame [self]
    (import org.allbinary.animation.AnimationEventHandler [AnimationEventHandler])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (self.timeDelayHelper.isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime))
      (self.movieIndexedAnimationInterface.nextFrame))
    (when (java_predicate self "isLastFrame")
      (. (AnimationEventHandler.getInstance) (fireEvent self.END_EVENT)))
    None)
  (defn isLastFrame [self]
    (if (= (self.movieIndexedAnimationInterface.getFrame) (- (self.getSize) 1))
      (return True)
      (return False))
    None)
  (defn previousFrame [self]
    (self.movieIndexedAnimationInterface.previousFrame)
    None)
  (defn setFrame [self index]
    (self.movieIndexedAnimationInterface.setFrame index)
    None)
  (defn getFrame [self]
    (return (self.movieIndexedAnimationInterface.getFrame)))
  (defn getSize [self]
    (return (self.movieIndexedAnimationInterface.getSize)))
  (defn setSequence [self sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintXY graphics (+ x self.captionDx) (+ y self.captionDy))
    (self.movieIndexedAnimationInterface.paintXY graphics (+ x self.captionDx self.dx) (+ y self.captionDy self.dy))
    None)
  (defn paintThreedXYZ [self graphics x y z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintThreedXYZ graphics (+ x self.captionDx) (+ y self.captionDy) z)
    (self.movieIndexedAnimationInterface.paintThreedXYZ graphics (+ x self.captionDx self.dx) (+ y self.captionDy self.dy) z)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.media.Player import Player
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.AnimationEventHandler import AnimationEventHandler
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

