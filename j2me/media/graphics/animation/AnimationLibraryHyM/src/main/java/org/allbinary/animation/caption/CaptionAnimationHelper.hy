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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.caption.CaptionAnimationHelperBase [CaptionAnimationHelperBase])
(defclass [java_inherited_overloads] CaptionAnimationHelper [CaptionAnimationHelperBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "timeHelper" None))
    (. (vars self) (setdefault "textAnimation" None))
    (. (vars self) (setdefault "captionAnimation" None))
    (. (vars self) (setdefault "animation" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.text.TextAnimation [TextAnimation])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.timeHelper (TimeDelayHelper 620))
    (setv self.textAnimation (TextAnimation (. (StringUtil.getInstance) EMPTY_STRING) (AnimationBehavior.getInstance)))
    (when (not-in "captionAnimation" (vars self))
      (setv self.captionAnimation None))
    (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    None)
  (defn __init__ [self #^ Animation captionAnimation #^ int captionDx #^ int captionDy #^ int dx #^ int dy]
    (__class__._java_defaults self)
    (import org.allbinary.animation.caption.CaptionAnimation [CaptionAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.captionAnimation (CaptionAnimation captionAnimation self.textAnimation captionDx captionDy dx dy))
    None)
  (defn isShowing [self]
    (if (is self.animation self.captionAnimation)
      (return True)
      (return False))
    None)
  (defn tick [self]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (self.timeHelper.isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime))
      (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0))))
    None)
  (defn update [self #^ str message #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.textAnimation.setBasicColorP basicColor)
    (self.textAnimation.setText message)
    (setv self.animation self.captionAnimation)
    (self.timeHelper.setStartTimeTNT)
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animation.paintXY graphics x y)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.text.TextAnimation import TextAnimation
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

