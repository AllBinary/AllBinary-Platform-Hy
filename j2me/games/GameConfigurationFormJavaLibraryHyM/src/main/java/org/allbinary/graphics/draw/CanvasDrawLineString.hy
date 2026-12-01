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
; package org.allbinary.graphics.draw
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass CanvasDrawLineString [UpdateMyFontInterface]
  (setv #^ CanvasDrawLineString NULL_CANVAS_DRAW_LINE_STRING None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.drawStringUtil (DrawStringUtil.getInstance))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    (setv self.fontHeight 0)
    None)
  (defn __init__ [self x y]
    (__class__._init_fields self)
    (setv self.x x)
    (setv self.y y)
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paint [self graphics string line]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.drawStringUtil.drawCenterString graphics string 0 (len string) self.x (+ self.y (* line self.fontHeight)))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
(import org.allbinary.graphics.draw.DrawStringUtil [DrawStringUtil])
(defn _CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRING []
  (return (CanvasDrawLineString 0 0)))

(lazy_static CanvasDrawLineString "NULL_CANVAS_DRAW_LINE_STRING" _CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRING)

