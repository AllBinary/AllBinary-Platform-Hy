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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] BasicPopupMenuPaintable [#* (java_bases Paintable UpdateMyFontInterface)]
  (setv #^ str NAME "MENU")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicSetColorUtil" None))
    (. (vars self) (setdefault "drawStringUtil" None))
    (. (vars self) (setdefault "label" None))
    (. (vars self) (setdefault "foregroundBasicColor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "rectangle" None))
    (. (vars self) (setdefault "BORDER" 0))
    (. (vars self) (setdefault "heightOffset" 0))
    (. (vars self) (setdefault "offset" 0))
    (. (vars self) (setdefault "animationInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (import org.allbinary.graphics.draw.DrawVerticalStringUtil [DrawVerticalStringUtil])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (setv self.drawStringUtil (DrawVerticalStringUtil.getInstance))
    (when (not-in "label" (vars self))
      (setv self.label None))
    (when (not-in "foregroundBasicColor" (vars self))
      (setv self.foregroundBasicColor None))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (when (not-in "rectangle" (vars self))
      (setv self.rectangle None))
    (when (not-in "BORDER" (vars self))
      (setv self.BORDER 0))
    (when (not-in "heightOffset" (vars self))
      (setv self.heightOffset 0))
    (when (not-in "offset" (vars self))
      (setv self.offset 0))
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    None)
  (defn __init__ [self #^ Rectangle rectangle #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.vector.RectangleFilledAnimation [RectangleFilledAnimation])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.foregroundBasicColor foregroundBasicColor)
    (setv self.label BasicPopupMenuPaintable.NAME)
    (setv self.rectangle rectangle)
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      (setv self.animationInterface (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
      (setv self.animationInterface (RectangleFilledAnimation (self.rectangle.getWidth) (self.rectangle.getHeight) (. (BasicColorFactory.getInstance) TRANSPARENT_GREY))))
    (self.init rectangle)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.animation.text.TextAnimation [TextAnimation])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureUtil [OpenGLFeatureUtil])
    (import org.allbinary.graphics.threed.SWTJOGLProcessor [SWTJOGLProcessor])
    (setv font (graphics.getFont))
    (setv features (Features.getInstance))
    (setv isOpenGL (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL)))
    (self.drawStringUtil.updateMeasurement graphics self.label)
    (setv BORDER 0)
    (cond
      (or (java_predicate J2MEUtil "isHTML") isOpenGL (java_predicate (MyFontProcessor.getInstance) "isFontLoaded"))
        (setv BORDER (java_divide (MyFontProcessor.defaultCharWidth font) 2))
      (or (java_predicate AndroidUtil "isAndroid") (java_predicate J2MEUtil "isJ2SE") SWTUtil.isSWT)
        (setv BORDER (MyFontProcessor.defaultCharWidth font))
      True
        (setv BORDER (* (MyFontProcessor.defaultCharWidth font) 2)))
    (setv self.BORDER BORDER)
    (setv self.heightOffset (- (self.rectangle.getHeight) (* (font.getHeight) (len BasicPopupMenuPaintable.NAME))))
    (when (java_predicate (OpenGLFeatureUtil.getInstance) "isAnyThreed")
      (-= self.heightOffset (+ (font.getHeight) 2))
      (if (java_predicate AndroidUtil "isAndroid")
        (setv self.heightOffset (font.getHeight))
        (-= self.heightOffset (+ (font.getHeight) 2))))
    (setv self.offset (if (and (<= (setx _jw (+ (>> (int self.heightOffset) (& (int 1) 31)) (if (java_predicate (SWTJOGLProcessor.getInstance) "isJOGL") 4 0))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (when (not (java_predicate TextAnimation "isFontTextureOffset"))
      (setv self.BORDER (>> (self.rectangle.getWidth) 1))
      (setv self.offset (>> (- (self.rectangle.getHeight) (* (font.getHeight) (len self.label))) 1)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn init [self #^ Rectangle rectangle]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.animation.vector.RectangleFilledAnimation [RectangleFilledAnimation])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (setv self.rectangle rectangle)
    (setv width (self.rectangle.getWidth))
    (setv height (self.rectangle.getHeight))
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      None
      (do
        (setv rectangleFilledAnimation self.animationInterface)
        (rectangleFilledAnimation.setWidth width)
        (rectangleFilledAnimation.setHeight height)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.GPoint [GPoint])
    (self.myFontProcessor.process graphics)
    (setv point (self.rectangle.getPoint))
    (setv x (point.getX))
    (setv y (point.getY))
    (setv width (self.rectangle.getWidth))
    (setv height (self.rectangle.getHeight))
    (self.animationInterface.paintXY graphics x y)
    (self.basicSetColorUtil.setBasicColorP graphics self.foregroundBasicColor)
    (self.drawStringUtil.paintVerticle graphics self.label (if (and (<= (setx _jw (+ x self.BORDER)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    (graphics.drawRect x y width height)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.text.TextAnimation import TextAnimation
; from org.allbinary.animation.vector.RectangleFilledAnimation import RectangleFilledAnimation
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.layer.SWTUtil import SWTUtil
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
; from org.allbinary.graphics.draw.DrawVerticalStringUtil import DrawVerticalStringUtil
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureUtil import OpenGLFeatureUtil
; from org.allbinary.graphics.threed.SWTJOGLProcessor import SWTJOGLProcessor

