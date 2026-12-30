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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.emulator.device.TrueTypeFontUtilBase [TrueTypeFontUtilBase])
;TTF
(defclass [java_inherited_overloads] TrueTypeFontUtil [TrueTypeFontUtilBase]
  (setv #^ TrueTypeFontUtil instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "preResourceImageUtil" None))
    (. (vars self) (setdefault "widthFloatArray" None))
    (. (vars self) (setdefault "fontImage" None))
    (. (vars self) (setdefault "widthScale" 0.0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (setv self.preResourceImageUtil (PreResourceImageUtil.getInstance))
    (when (not-in "widthFloatArray" (vars self))
      (setv self.widthFloatArray None))
    (setv self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
    (when (not-in "widthScale" (vars self))
      (setv self.widthScale 0.0))
    None)
  (defn [staticmethod] getInstance []
    (return TrueTypeFontUtil.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.AvianUtil [AvianUtil])
    (. (super) (__init__ 2))
    (__class__._init_fields self)
    (if (java_predicate AvianUtil "isAvian")
      (setv self.widthFloatArray [1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 961.0 961.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 952.0 952.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0])
      (setv self.widthFloatArray [1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0]))
    (setv self.widthScale (if (= self.scale 2) 1.2 1.0))
    None)
  (defn getFontBitmapGL [self #^ GL10 gl #^ str filename #^ int cellSize #^ BasicColor basicColor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.opengles.OpenGLCapabilities [OpenGLCapabilities])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (if (is self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
        (do
          (setv canvasStrings (CanvasStrings.getInstance))
          (setv openGLCapabilities (OpenGLCapabilities.getInstance))
          (cond
            (and (openGLCapabilities.isTextureSizeValid 1024) (= self.scale 2))
              (do
                (setv FONT_ATLAS_1024 "/font_1024.png")
                (setv image (Image.createImageFromInputStream (. (ResourceUtil.getInstance) (getResourceAsStream FONT_ATLAS_1024))))
                (image.setName canvasStrings.FONT_ATLAS)
                (setv self.fontImage (self.preResourceImageUtil.encapsulate image)))
            (openGLCapabilities.isTextureSizeValid 512)
              (do
                (setv FONT_ATLAS_512 "/font_512.png")
                (setv image (Image.createImageFromInputStream (. (ResourceUtil.getInstance) (getResourceAsStream FONT_ATLAS_512))))
                (image.setName canvasStrings.FONT_ATLAS)
                (setv self.fontImage (self.preResourceImageUtil.encapsulate image)))
            True
              (do
                (setv FONT_ATLAS_512 "/font_512.png")
                (setv image (Image.createImageFromInputStream (. (ResourceUtil.getInstance) (getResourceAsStream FONT_ATLAS_512))))
                (image.setName canvasStrings.FONT_ATLAS)
                (setv self.fontImage (self.preResourceImageUtil.encapsulate image))))
          (return self.fontImage))
        (return self.fontImage))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.EXCEPTION e)
        (raise (RuntimeError))))
    None)
  (defn saveFontAtlasAsFile [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.eclipse.swt.SWT [SWT])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.eclipse.swt.graphics.ImageLoader [ImageLoader])
    (import org.eclipse.swt.graphics.PaletteData [PaletteData])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv image (self.getFontBitmap None self.cellSize (. (BasicColorFactory.getInstance) WHITE)))
    (setv imageLoader (ImageLoader))
    (setv width (image.getWidth))
    (setv height (image.getHeight))
    (setv pixels (* [0] (- (& (+ (* width height) 0x80000000) 0xffffffff) 0x80000000)))
    (image.getRGB pixels 0 width 0 0 width height)
    (setv imageData (ImageData width height 32 (PaletteData 0xff0000 0xff00 0xff)))
    (for [index (range 0 (len pixels))]
      (&= (get pixels index) 0xffffff))
    (for [row (range 0 height)]
      ((getattr imageData "setPixels_j5_2" imageData.setPixels) 0 row width pixels (if (and (<= (setx _jw (* row width)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv imageData.transparentPixel (imageData.getPixel 0 0))
    (setv imageLoader.data [imageData])
    (imageLoader.save (+ (if (is-not (setx _js (. (CommonSeps.getInstance) PERIOD)) None) _js "null") (if (is-not (setx _js (. (CanvasStrings.getInstance) FONT_ATLAS)) None) _js "null")) SWT.IMAGE_PNG)
    None)
  (defn getFontBitmap [self #^ str filename #^ int cellSize #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv cellsPerRow2 (if (and (<= (setx _jw (* self.CELLS_PER_ROW 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv cellsPerRow3 (if (and (<= (setx _jw (* self.CELLS_PER_ROW 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv cellsPerRow4 (if (and (<= (setx _jw (* self.CELLS_PER_ROW 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv cellsPerRow5 (if (and (<= (setx _jw (* self.CELLS_PER_ROW 5)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv cellsPerRow6 (if (and (<= (setx _jw (* self.CELLS_PER_ROW 6)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv cellsPerRow7 (if (and (<= (setx _jw (* self.CELLS_PER_ROW 7)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv image (Image.createImage self.textureSize self.textureSize))
    (setv graphics (image.getGraphics))
    (graphics.setColor (int basicColor))
    (setv biggestHeight 0)
    (setv bounds (Rectangle (. (PointFactory.getInstance) (createXY 0 0)) cellSize cellSize))
    (setv x 0)
    (setv y 0)
    (for [index (range 0 self.size)]
      (self.characterArray.__setitem__ 0 (get self.pattern index))
      (self._characterWidth.__setitem__ index (bounds.getMaxX))
      (when (> (- (bounds.getMaxY) (. (bounds.getPoint) (getX))) biggestHeight)
        (setv biggestHeight (- (bounds.getMaxY) (. (bounds.getPoint) (getX)))))
      (setv x (if (and (<= (setx _jw (* (java_irem index self.CELLS_PER_ROW) cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv x (if (and (<= (setx _jw (+ x (>> (int cellSize) (& (int 1) 31)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv x (if (and (<= (setx _jw (- x (>> (int (get self._characterWidth index)) (& (int 1) 31)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv y (if (and (<= (setx _jw (>> (- (int cellSize)) (& (int 1) 31))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (>= index self.CELLS_PER_ROW)
        (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (when (>= index cellsPerRow2)
        (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (when (>= index cellsPerRow3)
        (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (when (>= index cellsPerRow4)
        (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (when (>= index cellsPerRow5)
        (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (when (>= index cellsPerRow6)
        (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (when (>= index cellsPerRow7)
        (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (setv y (if (and (<= (setx _jw (+ y cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv y (if (and (<= (setx _jw (- y (>> (int cellSize) (& (int 2) 31)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (graphics.drawChar (get self.characterArray 0) x y 0))
    (return image))
  (defn getFontWidths [self #^ str filename #^ int fontSize]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (for [index (range 0 self.size)]
      (self.characterArray.__setitem__ 0 (get self.pattern index))
      (if (= (get self.characterArray 0) " ")
        (setv (get self._characterWidth index) (java_idiv fontSize 4))
        (do
          (setv shortPatternIndex (self.shortPattern.find (get self.characterArray 0)))
          (setv w (if (and (<= (setx _jw (+ (java_d2i (/ (get self.widthFloatArray shortPatternIndex) 75.0)) 19)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv (get self._characterWidth index) w)
          (when (or (= (get self.characterArray 0) ".") (= (get self.characterArray 0) "1"))
            (setv (get self._characterWidth index) (if (<= (get self._characterWidth index) 2147483643) (+ (get self._characterWidth index) 4) (- (get self._characterWidth index) 4294967292))))
          (when (and (>= (get self.characterArray 0) "a") (< (get self.characterArray 0) "k"))
            (setv (get self._characterWidth index) (if (>= (get self._characterWidth index) (- 2147483646)) (- (get self._characterWidth index) 2) (+ (get self._characterWidth index) 4294967294))))
          (when (and (>= (get self.characterArray 0) "k") (< (get self.characterArray 0) "v"))
            (setv (get self._characterWidth index) (if (>= (get self._characterWidth index) (- 2147483644)) (- (get self._characterWidth index) 4) (+ (get self._characterWidth index) 4294967292))))
          (when (and (>= (get self.characterArray 0) "v") (< (get self.characterArray 0) "z"))
            (setv (get self._characterWidth index) (if (>= (get self._characterWidth index) (- 2147483640)) (- (get self._characterWidth index) 8) (+ (get self._characterWidth index) 4294967288))))
          (when (= (get self.characterArray 0) "D")
            (setv (get self._characterWidth index) (if (>= (get self._characterWidth index) (- 2147483644)) (- (get self._characterWidth index) 4) (+ (get self._characterWidth index) 4294967292))))
          (when (and (>= (get self.characterArray 0) "A") (<= (get self.characterArray 0) "Z"))
            (setv (get self._characterWidth index) (if (>= (get self._characterWidth index) (- 2147483646)) (- (get self._characterWidth index) 2) (+ (get self._characterWidth index) 4294967294))))))
      (setv (get self._characterWidth index) (java_d2i (* (float (get self._characterWidth index)) self.widthScale))))
    (return self._characterWidth)))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.eclipse.swt.SWT import SWT
; from org.eclipse.swt.graphics.ImageData import ImageData
; from org.eclipse.swt.graphics.ImageLoader import ImageLoader
; from org.eclipse.swt.graphics.PaletteData import PaletteData
; from org.allbinary.AvianUtil import AvianUtil
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.opengles.OpenGLCapabilities import OpenGLCapabilities
; from org.allbinary.image.PreResourceImageUtil import PreResourceImageUtil
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _TrueTypeFontUtil_instance []
  (return (TrueTypeFontUtil)))

(lazy_static TrueTypeFontUtil "instance" _TrueTypeFontUtil_instance)

