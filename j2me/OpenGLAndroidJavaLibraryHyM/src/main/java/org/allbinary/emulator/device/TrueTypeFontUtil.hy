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
; package org.allbinary.emulator.device
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.emulator.device.TrueTypeFontUtilBase [TrueTypeFontUtilBase])
;TTF
(defclass [java_inherited_overloads] TrueTypeFontUtil [TrueTypeFontUtilBase]
  (setv #^ TrueTypeFontUtil instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "preResourceImageUtil" None))
    (. (vars self) (setdefault "realFontSize" 0))
    (. (vars self) (setdefault "fontImage" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.preResourceImageUtil (PreResourceImageUtil.getInstance))
    (setv self.realFontSize 18)
    (setv self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
    None)
  (defn [staticmethod] getInstance []
    (return TrueTypeFontUtil.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__ 1))
    (__class__._init_fields self)
    None)
  (defn saveFontAtlasAsFile [self]
    (import java.io.File [File])
    (import java.io.FileOutputStream [FileOutputStream])
    (import android.graphics.Bitmap [Bitmap])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (try
      (setv commonStrings (CommonStrings.getInstance))
      (setv file (. (ResourceUtil.getInstance) (getContext) (getFilesDir)))
      (setv path (+ (file.getAbsolutePath) (. (CanvasStrings.getInstance) FONT_ATLAS)))
      (self.logUtil.putF path self commonStrings.CONSTRUCTOR)
      (setv fos (FileOutputStream path))
      (setv bitmap (. (self.fontImage.openGLBitmap.getImage) (getBitmap)))
      (bitmap.compress Bitmap.CompressFormat.PNG 100 fos)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.EXCEPTION e)))
    None)
  (defn getFontBitmapGL [self gl filename cellSize basicColor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Image [Image])
    (import android.graphics.Bitmap [Bitmap])
    (import android.graphics.Canvas [Canvas])
    (import android.graphics.Paint [Paint])
    (import android.graphics.Rect [Rect])
    (import android.graphics.Typeface [Typeface])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.microemu.android.device.AndroidImmutableImage [AndroidImmutableImage])
    (if (= self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
      (do
        (setv cellsPerRow2 (* self.CELLS_PER_ROW 2))
        (setv cellsPerRow3 (* self.CELLS_PER_ROW 3))
        (setv cellsPerRow4 (* self.CELLS_PER_ROW 4))
        (setv cellsPerRow5 (* self.CELLS_PER_ROW 5))
        (setv cellsPerRow6 (* self.CELLS_PER_ROW 6))
        (setv cellsPerRow7 (* self.CELLS_PER_ROW 7))
        (setv typeface Typeface.DEFAULT)
        (setv textureSize (self.getAsTextureSize (* self.CELLS_PER_ROW cellSize)))
        (setv bitmap (Bitmap.createBitmap textureSize textureSize Bitmap.Config.ARGB_8888))
        (setv canvas (Canvas bitmap))
        (setv paint (Paint))
        (paint.setTypeface typeface)
        (paint.setTextSize (float self.realFontSize))
        (paint.setAlpha (int basicColor.alpha))
        (paint.setColor (int basicColor))
        (setv biggestHeight 0)
        (setv bounds (Rect))
        (setv x 0)
        (setv y 0)
        (for [index (range 0 self.size)]
          (setv (get self.characterArray 0) (self.pattern.charAt index))
          (paint.getTextBounds self.characterArray 0 1 bounds)
          (setv (get self._characterWidth index) bounds.right)
          (when (> (- bounds.bottom bounds.top) biggestHeight)
            (setv biggestHeight (- bounds.bottom bounds.top)))
          (setv x (* (% index self.CELLS_PER_ROW) cellSize))
          (+= x (>> (int cellSize) (& (int 1) 31)))
          (-= x (>> (get self._characterWidth index) 1))
          (setv y 0)
          (when (>= index self.CELLS_PER_ROW)
            (+= y cellSize))
          (when (>= index cellsPerRow2)
            (+= y cellSize))
          (when (>= index cellsPerRow3)
            (+= y cellSize))
          (when (>= index cellsPerRow4)
            (+= y cellSize))
          (when (>= index cellsPerRow5)
            (+= y cellSize))
          (when (>= index cellsPerRow6)
            (+= y cellSize))
          (when (>= index cellsPerRow7)
            (+= y cellSize))
          (+= y cellSize)
          (-= y (>> (int cellSize) (& (int 2) 31)))
          (canvas.drawText self.characterArray 0 1 (- (float x) 3.0) (- (float y) 6.0) paint))
        (canvas.save)
        (setv image (AndroidImmutableImage.create bitmap))
        (setv self.fontImage (self.preResourceImageUtil.encapsulate image))
        (return self.fontImage))
      (return self.fontImage))
    None)
  (defn getFontWidths [self filename fontSize]
    (import android.graphics.Paint [Paint])
    (import android.graphics.Rect [Rect])
    (import android.graphics.Typeface [Typeface])
    (setv typeface Typeface.DEFAULT)
    (setv paint (Paint))
    (paint.setTypeface typeface)
    (paint.setTextSize (float fontSize))
    (paint.setARGB 255 255 255 255)
    (setv bounds (Rect))
    (for [index (range 0 self.size)]
      (setv (get self.characterArray 0) (self.pattern.charAt index))
      (paint.getTextBounds self.characterArray 0 1 bounds)
      (if (< index self.lastCapIndex)
        (cond
          (= (get self.characterArray 0) "1")
            (setv (get self._characterWidth index) (+ bounds.right 3))
          (or (= (get self.characterArray 0) "J") (= (get self.characterArray 0) "V") (= (get self.characterArray 0) "2") (= (get self.characterArray 0) "9") (= (get self.characterArray 0) "I") (= (get self.characterArray 0) "N") (= (get self.characterArray 0) "U"))
            (setv (get self._characterWidth index) (+ bounds.right 1))
          (or (= (get self.characterArray 0) "4") (= (get self.characterArray 0) "C") (= (get self.characterArray 0) "E") (= (get self.characterArray 0) "O"))
            (setv (get self._characterWidth index) (- bounds.right 2))
          (or (= (get self.characterArray 0) "B") (= (get self.characterArray 0) "D") (= (get self.characterArray 0) "G") (= (get self.characterArray 0) "H") (= (get self.characterArray 0) "T") (= (get self.characterArray 0) "W"))
            (setv (get self._characterWidth index) (- bounds.right 3))
          (or (= (get self.characterArray 0) "A") (= (get self.characterArray 0) "Q") (= (get self.characterArray 0) "R"))
            (setv (get self._characterWidth index) (- bounds.right 5))
          (= (get self.characterArray 0) "M")
            (setv (get self._characterWidth index) (- bounds.right 6))
          (= (get self.characterArray 0) "m")
            (setv (get self._characterWidth index) (- bounds.right 8))
          True
            (setv (get self._characterWidth index) bounds.right))
        (cond
          (= (get self.characterArray 0) " ")
            (setv (get self._characterWidth index) (+ bounds.right 10))
          (or (= (get self.characterArray 0) "l") (= (get self.characterArray 0) "i") (= (get self.characterArray 0) "j") (= (get self.characterArray 0) ".") (= (get self.characterArray 0) "!") (= (get self.characterArray 0) "|"))
            (setv (get self._characterWidth index) (+ bounds.right 6))
          (or (= (get self.characterArray 0) "f") (= (get self.characterArray 0) "t") (= (get self.characterArray 0) "u") (= (get self.characterArray 0) "v"))
            (setv (get self._characterWidth index) (+ bounds.right 1))
          (= (get self.characterArray 0) "r")
            (setv (get self._characterWidth index) (+ bounds.right 2))
          (or (= (get self.characterArray 0) "a") (= (get self.characterArray 0) "b") (= (get self.characterArray 0) "g") (= (get self.characterArray 0) "u"))
            (setv (get self._characterWidth index) (- bounds.right 1))
          (or (= (get self.characterArray 0) "o") (= (get self.characterArray 0) "e"))
            (setv (get self._characterWidth index) (- bounds.right 2))
          (= (get self.characterArray 0) "m")
            (setv (get self._characterWidth index) (- bounds.right 7))
          True
            (setv (get self._characterWidth index) bounds.right))))
    (setv (get self._characterWidth 0) (- (>> (int fontSize) (& (int 1) 31)) 2))
    (return self._characterWidth)))

; from java.io.File import File
; from java.io.FileOutputStream import FileOutputStream
; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from android.graphics.Bitmap import Bitmap
; from android.graphics.Canvas import Canvas
; from android.graphics.Paint import Paint
; from android.graphics.Rect import Rect
; from android.graphics.Typeface import Typeface
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.image.PreResourceImageUtil import PreResourceImageUtil
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.microemu.android.device.AndroidImageInterface import AndroidImageInterface
; from org.microemu.android.device.AndroidImmutableImage import AndroidImmutableImage
(defn _TrueTypeFontUtil_instance []
  (return (TrueTypeFontUtil)))

(lazy_static TrueTypeFontUtil "instance" _TrueTypeFontUtil_instance)

