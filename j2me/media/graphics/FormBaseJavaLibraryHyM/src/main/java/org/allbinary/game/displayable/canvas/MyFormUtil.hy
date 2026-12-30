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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MyFormUtil []
  (setv #^ MyFormUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.popupMenuRectangle RectangleFactory.SINGLETON)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return MyFormUtil.instance))
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.threed.SWTJOGLProcessor [SWTJOGLProcessor])
    (setv font (graphics.getFont))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv features (Features.getInstance))
    (setv isOpenGL (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL)))
    (setv TOTAL_CHAR_WIDTH (if (or (and (java_predicate (SWTJOGLProcessor.getInstance) "isJOGL") isOpenGL) (java_predicate (MyFontProcessor.getInstance) "isFontLoaded")) 2 3))
    (setv width (MyFontProcessor.defaultStringWidth font TOTAL_CHAR_WIDTH))
    (setv pointFactory (PointFactory.getInstance))
    (if (< (displayInfo.getLastHeight) 320)
      (setv self.popupMenuRectangle (Rectangle (pointFactory.createXY 0 25) width (+ (* (font.getHeight) 4) 2)))
      (setv self.popupMenuRectangle (Rectangle (pointFactory.createXY 0 (- (displayInfo.getLastHalfHeight) 70)) width (* (font.getHeight) 5))))
    None)
  (defn getPopupMenuRectangle [self]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (return self.popupMenuRectangle)))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.graphics.threed.SWTJOGLProcessor import SWTJOGLProcessor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _MyFormUtil_instance []
  (return (MyFormUtil)))

(lazy_static MyFormUtil "instance" _MyFormUtil_instance)

