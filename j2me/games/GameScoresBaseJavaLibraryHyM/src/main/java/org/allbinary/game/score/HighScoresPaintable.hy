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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.color.ColorChangeListener [ColorChangeListener])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] HighScoresPaintable [#* (java_bases Paintable ColorChangeListener UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "displayInfoSingleton" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "basicColor" None))
    (. (vars self) (setdefault "highScores" None))
    (. (vars self) (setdefault "anchor" 0))
    (. (vars self) (setdefault "charHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    (setv self.highScores (NullHighScoresSingletonFactory.getInstance))
    (setv self.anchor Anchor.TOP_LEFT)
    (when (not-in "charHeight" (vars self))
      (setv self.charHeight 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.charHeight (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.graphics.color.ColorChangeEvent [ColorChangeEvent])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (setv colorChangeEvent eventObject)
    (setv self.basicColor (colorChangeEvent.getBasicColorP))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.myFontProcessor.process graphics)
    (setv width (self.displayInfoSingleton.getLastWidth))
    (setv height (self.displayInfoSingleton.getLastHeight))
    (graphics.setColor (int (self.getBasicColorP)))
    (setv heading (self.highScores.getHeading))
    (setv topScoresWidth (>> (. (graphics.getFont) (stringWidth heading)) 1))
    (setv charHeight self.charHeight)
    (graphics.drawString heading (- (>> (int width) (& (int 1) 31)) topScoresWidth) charHeight self.anchor)
    (graphics.drawString (self.highScores.getColumnOneHeading) 10 (* charHeight 3) self.anchor)
    (setv columnTwoHeading (self.highScores.getColumnTwoHeading))
    (setv columnTwoHeadingWidth (. (graphics.getFont) (stringWidth columnTwoHeading)))
    (graphics.drawString columnTwoHeading (- width 10 columnTwoHeadingWidth) (* charHeight 3) self.anchor)
    (setv index 4)
    (setv largestSecondColumnWidth columnTwoHeadingWidth)
    (setv list_ (self.highScores.getList))
    (setv size (list_.size))
    (setv vectorIndex 0)
    (setv highScore None)
    (while (and (< vectorIndex size) (< (* charHeight index) (- height (* charHeight 2))))
      (setv highScore (get list_.objectArray vectorIndex))
      (setv nextScoreWidth (. (graphics.getFont) (stringWidth (highScore.getScoreString))))
      (when (> nextScoreWidth largestSecondColumnWidth)
        (setv largestSecondColumnWidth nextScoreWidth))
      (+= vectorIndex 1))
    (setv vectorIndex 0)
    (while (and (< vectorIndex size) (< (* charHeight index) (- height (* charHeight 2))))
      (setv highScore (get list_.objectArray vectorIndex))
      (graphics.drawString (highScore.getName) 10 (* charHeight index) self.anchor)
      (graphics.drawString (highScore.getScoreString) (- width 10 largestSecondColumnWidth) (* charHeight index) self.anchor)
      (+= index 1)
      (+= vectorIndex 1))
    None)
  (defn setBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn setHighScores [self highScores]
    (setv self.highScores highScores)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.ColorChangeEvent import ColorChangeEvent
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])

