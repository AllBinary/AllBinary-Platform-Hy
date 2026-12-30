; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.InitUpdatePaintable [InitUpdatePaintable])
(defclass [java_inherited_overloads] SelectionHudPaintable [#* (java_bases InitUpdatePaintable UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "y" 0))
    (. (vars self) (setdefault "primitiveLongUtil" None))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "x" 0))
    (. (vars self) (setdefault "textX" 0))
    (. (vars self) (setdefault "imageX" 0))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "color" 0))
    (. (vars self) (setdefault "width" 0))
    (. (vars self) (setdefault "height" 0))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "backgroundColor" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (setv self.y (- (& (+ (. (CommonButtons.getInstance) STANDARD_BUTTON_SIZE) 17 0x80000000) 0xffffffff) 0x80000000))
    (when (not-in "primitiveLongUtil" (vars self))
      (setv self.primitiveLongUtil None))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "textX" (vars self))
      (setv self.textX 0))
    (when (not-in "imageX" (vars self))
      (setv self.imageX 0))
    (setv self.basicColor (. (BasicColorFactory.getInstance) BLACK))
    (when (not-in "color" (vars self))
      (setv self.color 0))
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.animationInterface (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (setv self.backgroundColor (int (. (BasicColorFactory.getInstance) GREY)))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.update)
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 10000))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (setv commonButtons (CommonButtons.getInstance))
    (setv font (graphics.getFont))
    (self.setHeight (+ commonButtons.STANDARD_BUTTON_SIZE (font.getHeight)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn update [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (import org.allbinary.input.motion.button.TouchButtonLocationHelper [TouchButtonLocationHelper])
    (setv commonButtons (CommonButtons.getInstance))
    (setv touchButtonLocationHelper (TouchButtonLocationHelper))
    (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.x (+ commonButtons.STANDARD_BUTTON_SIZE (touchButtonLocationHelper.getColumnsRemainderHalf)))
    (setv self.textX (if (and (<= (setx _jw (+ (self.getX) 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.width (- (displayInfoSingleton.getLastWidth) (if (and (<= (setx _jw (* (self.getX) 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv self.imageX (- (+ (self.getWidth) (touchButtonLocationHelper.getColumnsRemainderHalf)) 10))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn updateSelectionInfo [self]
    None)
  (defn updateInfo [self]
    None)
  (defn getPrimitiveLongUtil [self]
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (return self.primitiveLongUtil))
  (defn setAnimationInterface [self #^ Animation animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.animationInterface animationInterface)
    None)
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterface))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getName [self]
    (return self.name))
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    (self.setColor (int basicColor))
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn setColor [self #^ int color]
    (setv self.color color)
    None)
  (defn getColor [self]
    (return self.color))
  (defn getWidth [self]
    (return self.width))
  (defn setHeight [self #^ int height]
    (setv self.height height)
    None)
  (defn getHeight [self]
    (return self.height))
  (defn getX [self]
    (return self.x))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (graphics.setColor self.backgroundColor)
    (graphics.drawRect (self.getX) self.y (self.getWidth) (self.getHeight))
    (graphics.setColor (self.getColor))
    (graphics.drawString (self.getName) self.textX self.y 0)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.input.motion.button.CommonButtons import CommonButtons
; from org.allbinary.input.motion.button.TouchButtonLocationHelper import TouchButtonLocationHelper
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil

