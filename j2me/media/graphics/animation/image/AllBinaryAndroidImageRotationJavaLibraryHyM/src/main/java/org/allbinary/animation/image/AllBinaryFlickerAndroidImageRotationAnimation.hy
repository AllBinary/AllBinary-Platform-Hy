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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.animation.image.ImageBaseRotationAnimation [ImageBaseRotationAnimation])
(defclass [java_inherited_overloads] AllBinaryFlickerAndroidImageRotationAnimation [ImageBaseRotationAnimation]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "imageModifierUtil" None))
    (. (vars self) (setdefault "androidImageUtil" None))
    (. (vars self) (setdefault "matrix" None))
    (. (vars self) (setdefault "halfWidth" 0))
    (. (vars self) (setdefault "halfHeight" 0))
    (. (vars self) (setdefault "increment" 0))
    (. (vars self) (setdefault "originalImage" None))
    (. (vars self) (setdefault "paintedFrame" 0))
    (. (vars self) (setdefault "paintChanged" False))
    None)
  (defn _init_fields [self]
    (import android.graphics.Matrix [Matrix])
    (import org.allbinary.media.image.AndroidImageUtil [AndroidImageUtil])
    (import org.allbinary.media.image.ImageModifierUtil [ImageModifierUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.imageModifierUtil (ImageModifierUtil.getInstanceOrCreate))
    (setv self.androidImageUtil (AndroidImageUtil.getInstance))
    (setv self.matrix (Matrix))
    (when (not-in "halfWidth" (vars self))
      (setv self.halfWidth 0))
    (when (not-in "halfHeight" (vars self))
      (setv self.halfHeight 0))
    (when (not-in "increment" (vars self))
      (setv self.increment 0))
    (when (not-in "originalImage" (vars self))
      (setv self.originalImage None))
    (when (not-in "paintedFrame" (vars self))
      (setv self.paintedFrame 0))
    (when (not-in "paintChanged" (vars self))
      (setv self.paintChanged False))
    None)
  (defn __init__ [self #^ Image originalImage #^ Image image #^ AngleInfo angleInfo #^ int totalAngle #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (. (super) (__init__ image angleInfo totalAngle animationBehavior))
    (__class__._init_fields self)
    (setv self.originalImage originalImage)
    (setv self.halfWidth (>> (image.getWidth) 1))
    (setv self.halfHeight (>> (image.getHeight) 1))
    (setv self.increment (- (% (+ (int (. (self.angleInfo.getAngleIncrementInfo) (getAngleIncrement))) 32768) 65536) 32768))
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (with [(java_monitor self.lockObject)]
      (when (or (is (self.getBasicColorP) None) (!= (int (self.getBasicColorP)) (int basicColor)))
        (self.imageModifierUtil.setColor self.originalImage (self.getImage) 0 basicColor)
        (setv self.paintChanged True))
      (java_super_call (super) "setBasicColorP" basicColor))
    None)
  (defn changeBasicColor [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.setBasicColorP basicColor)
    None)
  (defn setAlpha [self #^ int alpha]
    (with [(java_monitor self.lockObject)]
      (when (!= self.alphaP alpha)
        (setv self.paintChanged True))
      (java_super_call (super) "setAlpha" alpha)
      (self.imageModifierUtil.setAlpha self.originalImage (self.getImage) 0 self.alphaP))
    None)
  (defn nextRotation [self]
    (with [(java_monitor self.lockObject)]
      (java_super_call (super) "nextRotation"))
    None)
  (defn previousRotation [self]
    (with [(java_monitor self.lockObject)]
      (java_super_call (super) "previousRotation"))
    None)
  (defn setFrame [self #^ int index]
    (with [(java_monitor self.lockObject)]
      (java_super_call (super) "setFrame" index))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (with [(java_monitor self.lockObject)]
      (setv frame (self.getFrame))
      (when (or self.paintChanged (!= frame self.paintedFrame))
        (self.matrix.setRotate (if (and (<= (setx _jw (* (- frame self.paintedFrame) self.increment)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.halfWidth self.halfHeight)
        (self.androidImageUtil.rotate (self.getImage) self.originalImage self.matrix self.imageModifierUtil.paint)
        (setv self.paintedFrame frame)
        (setv self.paintChanged False))
      (java_super_call (super) "paintXY" graphics x y))
    None))

; from android.graphics.Matrix import Matrix
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.image.AndroidImageUtil import AndroidImageUtil
; from org.allbinary.media.image.ImageModifierUtil import ImageModifierUtil
; from org.allbinary.thread.SynchObject import SynchObject

