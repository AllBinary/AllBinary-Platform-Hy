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
; package org.allbinary.game.layer.pickup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
(defclass [java_inherited_overloads] IconLayer [AllBinaryLayer]
  (setv #^ IconLayer NULL_ICON_LAYER None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationInterface" None))
    None)
  (defn _init_fields [self]
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    None)
  (defn __init__ [self #^ Animation animationInterface #^ int width #^ int height]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.view.ViewPosition [ViewPosition])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING) (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) width height) (ViewPosition.getInstanceD)))
    (__class__._init_fields self)
    (setv self.animationInterface animationInterface)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintXY graphics self.x self.y)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintThreedXYZ graphics self.x self.y self.z)
    None)
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterface)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.view.ViewPosition import ViewPosition
(defn _IconLayer_NULL_ICON_LAYER []
  (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
  (return (IconLayer (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)) 0 0)))

(lazy_static IconLayer "NULL_ICON_LAYER" _IconLayer_NULL_ICON_LAYER)

