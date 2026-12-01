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
  (defn __init__ [self animationInterface overlayAnimationInterface captionDx captionDy dx dy]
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
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintXY graphics (+ x self.captionDx) (+ y self.captionDy))
    (self.overlayAnimationInterface.paintXY graphics (+ x self.captionDx self.dx) (+ y self.captionDy self.dy))
    None)
  (defn paintThreedXYZ [self graphics x y z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintThreedXYZ graphics (+ x self.captionDx) (+ y self.captionDy) z)
    (self.overlayAnimationInterface.paintThreedXYZ graphics (+ x self.captionDx self.dx) (+ y self.captionDy self.dy) z)
    None))

; from javax.microedition.lcdui.Graphics import Graphics

