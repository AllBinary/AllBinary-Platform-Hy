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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageUtil []
  (setv #^ ImageUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.IIOIMAGE_POOL_NAME "IIOIMAGE_POOL_NAME")
    (setv self.CREATE_BUFFERED_IMAGE "createBufferedImage")
    None)
  (defn [staticmethod] getInstance []
    (return ImageUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    None)
  (defn create [self #^ int width #^ int height]
    (import org.eclipse.swt.widgets.Display [Display])
    (import org.microemu.app.BareMain [BareMain])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv display (BareMain.shell.getDisplay))
    (return (Image display width height)))
  (defn createBufferedImage [self #^ (get list Image) bufferedImageArray #^ int percent #^ bool scale]
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv size (len bufferedImageArray))
    (setv scaledBufferedImageArray (* [None] size))
    (setv bufferedImage None)
    (setv imageData None)
    (for [index (range 0 size)]
      (setv bufferedImage (get bufferedImageArray index))
      (setv imageData (bufferedImage.getImageData))
      (setv newWidth (java_idiv (if (and (<= (setx _jw (* imageData.width percent)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 100))
      (setv newHeight (java_idiv (if (and (<= (setx _jw (* imageData.height percent)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 100))
      (setv (get scaledBufferedImageArray index) (self.createBufferedImage5 bufferedImage newWidth newHeight scale)))
    (return scaledBufferedImageArray))
  (defn createBufferedImage2 [self #^ (get list Image) bufferedImageArray #^ float percent #^ bool scale]
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv size (len bufferedImageArray))
    (setv scaledBufferedImageArray (* [None] size))
    (setv bufferedImage None)
    (setv imageData None)
    (for [index (range 0 size)]
      (setv bufferedImage (get bufferedImageArray index))
      (setv imageData (bufferedImage.getImageData))
      (setv newWidth (java_d2i (* (float imageData.width) percent)))
      (setv newHeight (java_d2i (* (float imageData.height) percent)))
      (setv (get scaledBufferedImageArray index) (self.createBufferedImage5 bufferedImage newWidth newHeight scale)))
    (return scaledBufferedImageArray))
  (defn createBufferedImage3 [self #^ (get list Image) bufferedImageArray #^ int width #^ int height #^ bool scale]
    (import org.eclipse.swt.graphics.Image [Image])
    (setv size (len bufferedImageArray))
    (setv scaledBufferedImageArray (* [None] size))
    (for [index (range 0 size)]
      (setv (get scaledBufferedImageArray index) (self.createBufferedImage5 (get bufferedImageArray index) width height scale)))
    (return scaledBufferedImageArray))
  (defn createBufferedImage4 [self #^ Image bufferedImage #^ int newWidth #^ int newHeight]
    (import org.eclipse.swt.graphics.Image [Image])
    (return (self.createBufferedImage5 bufferedImage newWidth newHeight True)))
  (defn createBufferedImage5 [self #^ Image bufferedImage #^ int newWidth #^ int newHeight #^ bool scale]
    (import org.eclipse.swt.graphics.Image [Image])
    (return (self.createBufferedImage6 bufferedImage newWidth newHeight scale False)))
  (defn createBufferedImage6 [self #^ Image bufferedImage #^ int newWidth #^ int newHeight #^ bool scale #^ bool allowTranslate]
    (import org.eclipse.swt.SWT [SWT])
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.eclipse.swt.graphics.Transform [Transform])
    (import org.microemu.app.BareMain [BareMain])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv imageData (bufferedImage.getImageData))
    (setv width (float imageData.width))
    (setv height (float imageData.height))
    (setv d_newWidth (float newWidth))
    (setv d_newHeight (float newHeight))
    (setv widthRatio (if width (/ d_newWidth width) (java_fdiv d_newWidth width)))
    (setv heightRatio (if height (/ d_newHeight height) (java_fdiv d_newHeight height)))
    (setv ratioX 1.0)
    (setv ratioY 1.0)
    (when scale
      (setv ratioX widthRatio)
      (setv ratioY heightRatio))
    (self.logUtil.putF (str (. (StringMaker) (appendfloat width) (append self.commonSeps.FORWARD_SLASH) (appendfloat height) (append self.commonSeps.COLON) (appendint newWidth) (append self.commonSeps.FORWARD_SLASH) (appendint newHeight) (append self.commonSeps.COLON) (appendfloat widthRatio) (append self.commonSeps.FORWARD_SLASH) (appendfloat heightRatio))) self self.CREATE_BUFFERED_IMAGE)
    (setv dx 0.0)
    (setv dy 0.0)
    (when (and (not scale) allowTranslate)
      (setv dx (/ (- (float newWidth) width) 2.0))
      (setv dy (/ (- (float newHeight) height) 2.0))
      (self.logUtil.putF (str (. (StringMaker) (append "Translate dx: ") (appendfloat dx) (append " dy: ") (appendfloat dy))) self self.CREATE_BUFFERED_IMAGE))
    (setv newBufferedImage (Image (BareMain.shell.getDisplay) newWidth newHeight))
    (setv gc (GC newBufferedImage))
    (setv affineTransform (Transform (gc.getDevice)))
    (affineTransform.scale ratioX ratioY)
    (affineTransform.translate dx dy)
    (gc.setTransform affineTransform)
    (gc.setAntialias SWT.ON)
    (gc.setInterpolation SWT.HIGH)
    (gc.drawImage bufferedImage 0 0 (. (bufferedImage.getBounds) width) (. (bufferedImage.getBounds) height) 0 0 newWidth newHeight)
    (gc.dispose)
    (return newBufferedImage))
  (defn drawTransformedImage [self #^ Image image #^ Composite parent #^ int dx #^ int dy #^ int width #^ int height]
    (import org.eclipse.swt.SWT [SWT])
    (import org.eclipse.swt.widgets.Canvas [Canvas])
    (import org.eclipse.swt.widgets.Composite [Composite])
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.eclipse.swt.events.PaintEvent [PaintEvent])
    (import org.eclipse.swt.events.PaintListener [PaintListener])
    (import org.eclipse.swt.graphics.Transform [Transform])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv imageCanvas (Canvas parent SWT.NONE))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70717 [PaintListener]
      (defn paintControl [self #^ PaintEvent event]
        (import org.eclipse.swt.SWT [SWT])
        (import org.eclipse.swt.graphics.GC [GC])
        (import org.eclipse.swt.events.PaintEvent [PaintEvent])
        (import org.eclipse.swt.graphics.Transform [Transform])
        (setv gc event.gc)
        (setv affineTransform (Transform (gc.getDevice)))
        (affineTransform.translate (float dx) (float dy))
        (gc.setAntialias SWT.ON)
        (gc.setInterpolation SWT.HIGH)
        (gc.drawImage image 0 0 (. (image.getBounds) width) (. (image.getBounds) height) 0 0 width height)
        None))
    (imageCanvas.addPaintListener (_JavaListenerN70717))
    (return imageCanvas))
  (defn toString [self #^ Image bufferedImage]
    (import org.eclipse.swt.graphics.ImageData [ImageData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.eclipse.swt.graphics.Image [Image])
    (setv commonLabels (CommonLabels.getInstance))
    (setv stringBuffer (StringMaker))
    (setv imageData (bufferedImage.getImageData))
    (stringBuffer.append " org.eclipse.swt.graphics.Image: ")
    (stringBuffer.append commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint imageData.width)
    (stringBuffer.append commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint imageData.height)
    (stringBuffer.append " Type: ")
    (stringBuffer.appendint imageData.type_)
    (return (str stringBuffer))))

; from org.eclipse.swt.SWT import SWT
; from org.eclipse.swt.widgets.Canvas import Canvas
; from org.eclipse.swt.widgets.Composite import Composite
; from org.eclipse.swt.graphics.GC import GC
; from org.eclipse.swt.graphics.ImageData import ImageData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.eclipse.swt.events.PaintEvent import PaintEvent
; from org.eclipse.swt.events.PaintListener import PaintListener
; from org.eclipse.swt.graphics.Transform import Transform
; from org.eclipse.swt.widgets.Display import Display
; from org.microemu.app.BareMain import BareMain
; from org.eclipse.swt.graphics.Image import Image
(defn _ImageUtil_instance []
  (return (ImageUtil)))

(lazy_static ImageUtil "instance" _ImageUtil_instance)

