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
; package org.allbinary.game.combat.damage
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.combat.damage.DamageFloaters [DamageFloaters])
(defclass [java_inherited_overloads] AnimationDamageFloaters [DamageFloaters]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "layerInterface" None))
    (. (vars self) (setdefault "animationInterfaceArray" None))
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "dx" 0))
    (. (vars self) (setdefault "dy" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "layerInterface" (vars self))
      (setv self.layerInterface None))
    (when (not-in "animationInterfaceArray" (vars self))
      (setv self.animationInterfaceArray None))
    (when (not-in "circularIndexUtil" (vars self))
      (setv self.circularIndexUtil None))
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    None)
  (defn __init__ [self layerInterface animationInterfaceArray dx dy]
    (__class__._java_defaults self)
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.animationInterfaceArray animationInterfaceArray)
    (for [index (range (- (len self.animationInterfaceArray) 1) (- 0 1) (- 1))]
      (. (get self.animationInterfaceArray index) (setFrame (- (. (get self.animationInterfaceArray index) (getSize)) 1))))
    (setv self.layerInterface layerInterface)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance (len self.animationInterfaceArray)))
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn add [self damage]
    (setv i (self.circularIndexUtil.getIndex))
    (. (get self.animationInterfaceArray i) (setFrame 0))
    (self.circularIndexUtil.next)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (try
      (setv viewPosition (self.layerInterface.getViewPosition))
      (setv x (viewPosition.getX))
      (setv y (viewPosition.getY))
      (for [index (range 0 (len self.animationInterfaceArray))]
        (setv animationInterface (get self.animationInterfaceArray index))
        (when (< (animationInterface.getFrame) (- (animationInterface.getAnimationSize) 1))
          (setv delta (* (animationInterface.getFrame) 20))
          (animationInterface.paintXY graphics (+ x self.dx) (+ (- y delta) self.dy))
          (animationInterface.nextFrame)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (setv canvasStrings (CanvasStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self canvasStrings.PAINT e)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
; from org.allbinary.view.ViewPosition import ViewPosition
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

