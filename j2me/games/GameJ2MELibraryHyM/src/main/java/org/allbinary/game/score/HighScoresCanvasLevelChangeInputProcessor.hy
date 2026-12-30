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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.game.score.HighScoresCanvasInputProcessor [HighScoresCanvasInputProcessor])
(defclass [java_inherited_overloads] HighScoresCanvasLevelChangeInputProcessor [#* (java_bases HighScoresCanvasInputProcessor UpdateMyFontInterface)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfoSingleton" None))
    (. (vars self) (setdefault "INSTRUCTIONS" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "fontHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.INSTRUCTIONS "(Right = Next Track, Left = Previous Track)")
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.anchor Anchor.TOP_LEFT)
    (setv self.fontHeight 0)
    None)
  (defn __init__ [self #^ HighScoresCanvas highScoresCanvas]
    (__class__._java_defaults self)
    (import org.allbinary.game.score.displayable.HighScoresCanvas [HighScoresCanvas])
    (. (super) (__init__ highScoresCanvas))
    (__class__._init_fields self)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn open [self]
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (. (GameKeyEventHandler.getInstance) (addListener self))
    None)
  (defn close [self]
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (. (GameKeyEventHandler.getInstance) (removeListener self))
    None)
  (defn update [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.event.GameKeyEventUtil [GameKeyEventUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (setv list_ (self.getGameKeyEventList))
      (setv size (list_.size))
      (for [index (range 0 size)]
        (setv anyType (get list_.objectArray index))
        (setv key (GameKeyEventUtil.getKey anyType))
        (cond
          (= key Canvas.RIGHT)
            (. (self.getHighScoresCanvas) (getGameInfo) (nextGameLevel))
          (= key Canvas.LEFT)
            (. (self.getHighScoresCanvas) (getGameInfo) (previousGameLevel)))
        (. (self.getHighScoresCanvas) (executeUpdate)))
      (list_.clear))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv width (self.displayInfoSingleton.getLastWidth))
    (setv topScoresWidth (>> (. (graphics.getFont) (stringWidth self.INSTRUCTIONS)) 1))
    (graphics.drawString self.INSTRUCTIONS (if (and (<= (setx _jw (- (>> (int width) (& (int 1) 31)) topScoresWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (* self.fontHeight 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.anchor)
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.event.GameKeyEventHandler import GameKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEventUtil import GameKeyEventUtil
; from org.allbinary.game.score.displayable.HighScoresCanvas import HighScoresCanvas
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.util.BasicArrayList import BasicArrayList

