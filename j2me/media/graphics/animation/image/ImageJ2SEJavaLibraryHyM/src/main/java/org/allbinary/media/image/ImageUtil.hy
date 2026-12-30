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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageUtil []
  (setv #^ ImageUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.IIOIMAGE_POOL_NAME "IIOIMAGE_POOL_NAME")
    (setv self.CREATE_BUFFERED_IMAGE "createBufferedImage")
    None)
  (defn [staticmethod] getInstance []
    (return ImageUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getDefaultConfiguration [self]
    (setv ge (GraphicsEnvironment.getLocalGraphicsEnvironment))
    (setv gd (ge.getDefaultScreenDevice))
    (return (gd.getDefaultConfiguration)))
  (defn create [self #^ int width #^ int height]
    (setv graphicsConfiguration (self.getDefaultConfiguration))
    (return (graphicsConfiguration.createCompatibleImage width height Transparency.TRANSLUCENT)))
  (defn createBufferedImageForResize [self #^ (get list BufferedImage) bufferedImageArray #^ int percent #^ bool scale]
    (setv size (len bufferedImageArray))
    (setv scaledBufferedImageArray (* [None] size))
    (setv bufferedImage None)
    (for [index (range 0 size)]
      (setv bufferedImage (get bufferedImageArray index))
      (setv newWidth (int (java_divide (* (bufferedImage.getWidth) percent) 100)))
      (setv newHeight (int (java_divide (* (bufferedImage.getHeight) percent) 100)))
      (setv (get scaledBufferedImageArray index) (self.createBufferedImage bufferedImage newWidth newHeight scale)))
    (return scaledBufferedImageArray))
  (defn createBufferedImage2 [self #^ (get list BufferedImage) bufferedImageArray #^ float percent #^ bool scale]
    (setv size (len bufferedImageArray))
    (setv scaledBufferedImageArray (* [None] size))
    (setv bufferedImage None)
    (for [index (range 0 size)]
      (setv bufferedImage (get bufferedImageArray index))
      (setv newWidth (int (* (bufferedImage.getWidth) percent)))
      (setv newHeight (int (* (bufferedImage.getHeight) percent)))
      (setv (get scaledBufferedImageArray index) (self.createBufferedImage bufferedImage newWidth newHeight scale)))
    (return scaledBufferedImageArray))
  (defn createBufferedImage3 [self #^ (get list BufferedImage) bufferedImageArray #^ int width #^ int height #^ bool scale]
    (setv size (len bufferedImageArray))
    (setv scaledBufferedImageArray (* [None] size))
    (for [index (range 0 size)]
      (setv (get scaledBufferedImageArray index) (self.createBufferedImage (get bufferedImageArray index) width height scale)))
    (return scaledBufferedImageArray))
  (defn createBufferedImageForSave [self #^ BufferedImage bufferedImage #^ int newWidth #^ int newHeight]
    (return (self.createBufferedImage bufferedImage newWidth newHeight True)))
  (defn createBufferedImage [self #^ BufferedImage bufferedImage #^ int newWidth #^ int newHeight #^ bool scale]
    (return (self.createBufferedImageAllowTranslate bufferedImage newWidth newHeight scale False)))
  (defn createBufferedImageAllowTranslate [self #^ BufferedImage bufferedImage #^ int newWidth #^ int newHeight #^ bool scale #^ bool allowTranslate]
    (setv width (bufferedImage.getWidth))
    (setv height (bufferedImage.getHeight))
    (setv d_newWidth (float newWidth))
    (setv d_newHeight (float newHeight))
    (setv widthRatio (if width (/ d_newWidth width) (java_fdiv d_newWidth width)))
    (setv heightRatio (if height (/ d_newHeight height) (java_fdiv d_newHeight height)))
    (setv ratioX 1.0)
    (setv ratioY 1.0)
    (when scale
      (setv ratioX widthRatio)
      (setv ratioY heightRatio))
    (setv affineTransform (AffineTransform.getScaleInstance ratioX ratioY))
    (when (and (not scale) allowTranslate)
      (setv dx (/ (- (float newWidth) width) 2.0))
      (setv dy (/ (- (float newHeight) height) 2.0))
      (affineTransform.translate dx dy))
    (setv newBufferedImage (BufferedImage newWidth newHeight BufferedImage.TYPE_INT_ARGB_PRE))
    (setv graphics (newBufferedImage.createGraphics))
    (graphics.drawRenderedImage bufferedImage affineTransform)
    (return newBufferedImage))
  (defn createBufferedImageWithLargerCanvas [self #^ BufferedImage bufferedImage #^ int newWidth #^ int newHeight]
    (setv width (bufferedImage.getWidth))
    (setv height (bufferedImage.getHeight))
    (setv d_newWidth (float newWidth))
    (setv d_newHeight (float newHeight))
    (setv widthRatio (if width (/ d_newWidth width) (java_fdiv d_newWidth width)))
    (setv heightRatio (if height (/ d_newHeight height) (java_fdiv d_newHeight height)))
    (setv dx2 (java_d2i (- (float newWidth) width)))
    (setv dy2 (java_d2i (- (float newHeight) height)))
    (setv dx (java_idiv dx2 2))
    (setv dy (java_idiv dy2 2))
    (setv dx4 (java_idiv dx2 4))
    (setv dy4 (java_idiv dy2 4))
    (setv newBufferedImage (BufferedImage newWidth newHeight BufferedImage.TYPE_INT_ARGB_PRE))
    (setv graphics (newBufferedImage.createGraphics))
    (graphics.drawImage bufferedImage dx4 dy4 None)
    (return newBufferedImage))
  (defn convertToBufferedImage [self #^ Image toolkitImage]
    (import javax.microedition.lcdui.Image [Image])
    (when (is toolkitImage None)
      (return None))
    (setv bufferedImage (BufferedImage (toolkitImage.getWidth None) (toolkitImage.getHeight None) BufferedImage.TYPE_INT_ARGB))
    (setv g2d (bufferedImage.createGraphics))
    (g2d.drawImage toolkitImage 0 0 None)
    (g2d.dispose)
    (return bufferedImage))
  (defn getBufferedImage [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.j2se.J2SEImmutableImage [J2SEImmutableImage])
    (import org.microemu.device.j2se.J2SEMutableImage [J2SEMutableImage])
    (setv bufferedImage None)
    (if (java_predicate image "isMutable")
      (do
        (setv j2seImage image)
        (setv bufferedImage (j2seImage.getImage)))
      (do
        (setv j2seImage image)
        (setv bufferedImage (j2seImage.getImage))))
    (return bufferedImage))
  (defn toString [self #^ BufferedImage bufferedImage]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv commonLabels (CommonLabels.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append " BufferedImage -")
    (stringBuffer.append commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint (int (bufferedImage.getWidth)))
    (stringBuffer.append commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (int (bufferedImage.getHeight)))
    (stringBuffer.append " Type: ")
    (stringBuffer.appendint (int (bufferedImage.getType)))
    (return (str stringBuffer))))

; from java.awt.Graphics2D import Graphics2D
; from java.awt.GraphicsConfiguration import GraphicsConfiguration
; from java.awt.GraphicsDevice import GraphicsDevice
; from java.awt.GraphicsEnvironment import GraphicsEnvironment
; from java.awt.Transparency import Transparency
; from java.awt.geom.AffineTransform import AffineTransform
; from java.awt.image.BufferedImage import BufferedImage
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.microemu.device.j2se.J2SEImmutableImage import J2SEImmutableImage
; from org.microemu.device.j2se.J2SEMutableImage import J2SEMutableImage
(defn _ImageUtil_instance []
  (return (ImageUtil)))

(lazy_static ImageUtil "instance" _ImageUtil_instance)

