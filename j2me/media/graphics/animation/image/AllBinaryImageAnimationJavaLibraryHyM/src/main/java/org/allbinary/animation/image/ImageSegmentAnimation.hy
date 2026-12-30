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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.image.ImageAnimation [ImageAnimation])
(defclass [java_inherited_overloads] ImageSegmentAnimation [ImageAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "startX" 0))
    (. (vars self) (setdefault "startY" 0))
    (. (vars self) (setdefault "drawWidth" 0))
    (. (vars self) (setdefault "drawHeight" 0))
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "sequenceArray" None))
    None)
  (defn _init_fields [self]
    (when (not-in "startX" (vars self))
      (setv self.startX 0))
    (when (not-in "startY" (vars self))
      (setv self.startY 0))
    (when (not-in "drawWidth" (vars self))
      (setv self.drawWidth 0))
    (when (not-in "drawHeight" (vars self))
      (setv self.drawHeight 0))
    (when (not-in "circularIndexUtil" (vars self))
      (setv self.circularIndexUtil None))
    (when (not-in "sequenceArray" (vars self))
      (setv self.sequenceArray None))
    None)
  (defn __init__ [self #^ Image image #^ (get list int) sequenceArray #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ image animationBehavior))
    (__class__._init_fields self)
    (setv self.startX 0)
    (setv self.startY 0)
    (setv self.drawWidth (. (self.getImage) (getWidth)))
    (setv self.drawHeight (. (self.getImage) (getHeight)))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance self.drawHeight))
    (setv self.sequenceArray sequenceArray)
    None)
  (defn nextFrame [self]
    (self.circularIndexUtil.next)
    None)
  (defn previousFrame [self]
    (self.circularIndexUtil.previous)
    None)
  (defn setFrame [self #^ int index]
    (self.circularIndexUtil.setIndex index)
    None)
  (defn getFrame [self]
    (return (self.circularIndexUtil.getIndex)))
  (defn getSize [self]
    (return (self.circularIndexUtil.getSize)))
  (defn setSequence [self #^ (get list int) sequenceArray]
    (setv self.sequenceArray sequenceArray)
    None)
  (defn getSequence [self]
    (return self.sequenceArray))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getStartX [self]
    (return self.startX))
  (defn setStartX [self #^ int startX]
    (setv self.startX startX)
    None)
  (defn getStartY [self]
    (return self.startY))
  (defn setStartY [self #^ int startY]
    (setv self.startY startY)
    None)
  (defn getDrawWidth [self]
    (return self.drawWidth))
  (defn setDrawWidth [self #^ int drawWidth]
    (setv self.drawWidth drawWidth)
    None)
  (defn getDrawHeight [self]
    (return self.drawHeight))
  (defn setDrawHeight [self #^ int drawHeight]
    (setv self.drawHeight drawHeight)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

