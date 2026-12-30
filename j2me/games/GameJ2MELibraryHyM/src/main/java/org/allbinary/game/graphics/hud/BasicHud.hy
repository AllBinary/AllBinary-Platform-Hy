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
; package org.allbinary.game.graphics.hud
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass BasicHud [UpdateMyFontInterface]
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.canvasStrings (CanvasStrings.getInstance))
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (setv self.displayInfo (DisplayInfoSingleton.getInstance))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (when (not-in "location" (vars self))
      (setv self.location 0))
    (when (not-in "direction" (vars self))
      (setv self.direction 0))
    (when (not-in "bufferZone" (vars self))
      (setv self.bufferZone 0))
    (when (not-in "bufferZoneY" (vars self))
      (setv self.bufferZoneY 0))
    (setv self.hudGraphicsPosition HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION)
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    (setv self.basicColor (. (BasicColorFactory.getInstance) BLACK))
    (when (not-in "color" (vars self))
      (setv self.color 0))
    (when (not-in "updateMaxWidth" (vars self))
      (setv self.updateMaxWidth 0))
    (when (not-in "updateMaxHeight" (vars self))
      (setv self.updateMaxHeight 0))
    (when (not-in "offsetY" (vars self))
      (setv self.offsetY 0))
    None)
  (defn __init__ [self #^ int location #^ int direction #^ int bufferZone #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (__class__._init_fields self)
    (self.setLocation location)
    (self.setDirection direction)
    (self.setBufferZone bufferZone)
    (self.onDisplayChangeEvent (. (DisplayInfoSingleton.getInstance) displayChangeEvent))
    (self.setBasicColorP basicColor)
    (setv self.color (int basicColor))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv self.hudGraphicsPosition (self.getHudGraphicsPositionWH (self.displayInfo.getLastWidth) (self.displayInfo.getLastHeight) self.updateMaxWidth self.updateMaxHeight))
      (setv self.x (. (self.hudGraphicsPosition.getPoint) (getX)))
      (self.setY (. (self.hudGraphicsPosition.getPoint) (getY)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn getLocation [self]
    (return self.location))
  (defn getDirection [self]
    (return self.direction))
  (defn getHudGraphicsPositionWH [self #^ int width #^ int height #^ int maxWidth #^ int maxHeight]
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.game.graphics.hud.HudGraphicsPosition [HudGraphicsPosition])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.Anchor [Anchor])
    (setv x 0)
    (setv y 0)
    (setv anchor 0)
    (setv basicHudFactory (BasicHudFactory.getInstance))
    (cond
      (= basicHudFactory.BOTTOMLEFT (self.getLocation))
        (do
          (setv x (if (and (<= (setx _jw (+ self.bufferZone 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv y (if (and (<= (setx _jw (- height maxHeight self.bufferZone)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv anchor (& Graphics.BOTTOM Graphics.LEFT)))
      (= basicHudFactory.BOTTOMRIGHT (self.getLocation))
        (do
          (setv x (if (and (<= (setx _jw (- width maxWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv y (if (and (<= (setx _jw (- height maxHeight self.bufferZone)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv anchor (& Graphics.BOTTOM Graphics.RIGHT)))
      (= basicHudFactory.TOPLEFT (self.getLocation))
        (do
          (setv x (if (and (<= (setx _jw (+ self.bufferZone 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv y self.bufferZoneY)
          (setv anchor Anchor.TOP_LEFT))
      (= basicHudFactory.TOPRIGHT (self.getLocation))
        (do
          (setv x (if (and (<= (setx _jw (- width maxWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv y self.bufferZoneY)
          (setv anchor (& Graphics.TOP Graphics.RIGHT)))
      (= basicHudFactory.TOPCENTER (self.getLocation))
        (do
          (setv x (java_idiv (if (and (<= (setx _jw (- width maxWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 2))
          (setv y self.bufferZoneY)
          (setv anchor (& Graphics.TOP Graphics.HCENTER)))
      (= basicHudFactory.BOTTOMCENTER (self.getLocation))
        (do
          (setv x (java_idiv (if (and (<= (setx _jw (- width maxWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 2))
          (setv y (if (and (<= (setx _jw (- height maxHeight self.bufferZone)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv anchor (& Graphics.BOTTOM Graphics.HCENTER)))
      (= basicHudFactory.ABSOLUTE (self.getLocation))
        (do
          (setv x maxHeight)
          (setv y maxWidth)
          (setv anchor 0)))
    (return (HudGraphicsPosition (self.getPoint x y) anchor)))
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn getPoint [self #^ int x #^ int y]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (return (. (PointFactory.getInstance) (createXY x y))))
  (defn getBufferZone [self]
    (return self.bufferZone))
  (defn setBufferZone [self #^ int bufferZone]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (setv self.bufferZone bufferZone)
    (if (java_predicate J2MEUtil "isHTML")
      (setv self.bufferZoneY self.bufferZone)
      (setv self.bufferZoneY (if (and (<= (setx _jw (+ self.bufferZone 5)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn setLocation [self #^ int location]
    (setv self.location location)
    None)
  (defn setDirection [self #^ int direction]
    (setv self.direction direction)
    None)
  (defn getHudGraphicsPosition [self]
    (return self.hudGraphicsPosition))
  (defn getColor [self]
    (return self.color))
  (defn getX [self]
    (return self.x))
  (defn setX [self #^ int x]
    (setv self.x x)
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn setY [self #^ int y]
    (setv self.y y)
    None)
  (defn getY [self]
    (return self.y))
  (defn paintSSO [self #^ Graphics graphics #^ str string #^ str string2 #^ int offset]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.basicSetColorUtil.setBasicColorP graphics (self.getBasicColorP))
    (graphics.drawString string self.x (self.getY) (self.hudGraphicsPosition.getAnchor))
    (graphics.drawString string2 (if (and (<= (setx _jw (+ self.x offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (self.getY) (self.hudGraphicsPosition.getAnchor))
    None)
  (defn paintSSOO [self #^ Graphics graphics #^ str string #^ str string2 #^ int offset #^ int offset2]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (graphics.setColor (self.getColor))
    (graphics.drawString string (if (and (<= (setx _jw (+ self.x offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (self.getY) (self.hudGraphicsPosition.getAnchor))
    (graphics.drawString string2 (if (and (<= (setx _jw (+ self.x offset2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (self.getY) (self.hudGraphicsPosition.getAnchor))
    None)
  (defn paintDXY [self #^ Graphics graphics #^ (get list str) charArray #^ int offset #^ int len_ #^ (get list str) charArray2 #^ int offset2 #^ int len2 #^ int xOffset #^ int xOffset2]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.basicSetColorUtil.setBasicColorP graphics (self.getBasicColorP))
    (setv y (self.getY))
    (graphics.drawChars charArray offset len_ (if (and (<= (setx _jw (+ self.x xOffset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y (self.hudGraphicsPosition.getAnchor))
    (graphics.drawChars charArray2 offset2 len2 (if (and (<= (setx _jw (+ self.x xOffset2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y (self.hudGraphicsPosition.getAnchor))
    None)
  (defn paintDX [self #^ Graphics graphics #^ (get list str) charArray #^ int offset #^ int len_ #^ (get list str) charArray2 #^ int offset2 #^ int len2 #^ int xOffset]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.basicSetColorUtil.setBasicColorP graphics (self.getBasicColorP))
    (setv y (self.getY))
    (graphics.drawChars charArray offset len_ self.x y (self.hudGraphicsPosition.getAnchor))
    (graphics.drawChars charArray2 offset2 len2 (if (and (<= (setx _jw (+ self.x xOffset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y (self.hudGraphicsPosition.getAnchor))
    None)
  (defn paintOffsetAndLength [self #^ Graphics graphics #^ (get list str) charArray #^ int offset #^ int len_]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.basicSetColorUtil.setBasicColorP graphics (self.getBasicColorP))
    (setv y (self.getY))
    (graphics.drawChars charArray offset len_ self.x y (self.hudGraphicsPosition.getAnchor))
    None)
  (defn paintString [self #^ Graphics graphics #^ str string]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.basicSetColorUtil.setBasicColorP graphics (self.getBasicColorP))
    (setv y (if (and (<= (setx _jw (+ (self.getY) self.offsetY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (graphics.drawString string self.x y (self.hudGraphicsPosition.getAnchor))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.game.graphics.hud.HudGraphicsPosition [HudGraphicsPosition])

