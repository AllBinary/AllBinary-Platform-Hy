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
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageScaleUtil []
  (setv #^ ImageScaleUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.anchor Anchor.TOP_LEFT)
    (setv self.imageBasicArrayList (BasicArrayListD))
    (setv self.scaledImageBasicArrayList (BasicArrayListD))
    (setv self.scaleXBasicArrayList (BasicArrayListD))
    (setv self.scaleYBasicArrayList (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return ImageScaleUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createImage2 [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleNominatorX #^ float scaleDenominatorX #^ float scaleNominatorY #^ float scaleDenominatorY #^ bool cached]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (return (self.createImage3 imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached True)))
  (defn createImage3 [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleNominatorX #^ float scaleDenominatorX #^ float scaleNominatorY #^ float scaleDenominatorY #^ bool cached #^ bool mutable]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (setv scaleX (if scaleDenominatorX (/ scaleNominatorX scaleDenominatorX) (java_fdiv scaleNominatorX scaleDenominatorX)))
    (setv scaleY (if scaleDenominatorY (/ scaleNominatorY scaleDenominatorY) (java_fdiv scaleNominatorY scaleDenominatorY)))
    (return (self.createImage imageCache originalImage scaleX scaleY cached)))
  (defn createImage [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleX #^ float scaleY #^ bool cached]
    (import android.graphics.Bitmap [Bitmap])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (setv originalAndroidImage originalImage)
    (setv originalBitmap (originalAndroidImage.getBitmap))
    (setv width (int (* (originalBitmap.getWidth) scaleX)))
    (setv height (int (* (originalBitmap.getHeight) scaleY)))
    (setv index (self.imageBasicArrayList.indexOf originalImage))
    (setv alreadyAvailable False)
    (when (>= index 0)
      (setv scaleX2Float (self.scaleXBasicArrayList.get index))
      (setv scaleX2 (float scaleX2Float))
      (setv scaleY2Float (self.scaleYBasicArrayList.get index))
      (setv scaleY2 (float scaleY2Float))
      (when (and (= scaleX2 scaleX) (= scaleY2 scaleY))
        (setv alreadyAvailable True)))
    (if alreadyAvailable
      (return (self.scaledImageBasicArrayList.get index))
      (do
        (setv scaledImage (self.getScaledImage imageCache originalImage scaleX scaleY width height cached))
        (self.imageBasicArrayList.add originalImage)
        (self.scaledImageBasicArrayList.add scaledImage)
        (self.scaleXBasicArrayList.add scaleX)
        (self.scaleYBasicArrayList.add scaleY)
        (return scaledImage)))
    None)
  (defn getScaledImage [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleX #^ float scaleY #^ int width #^ int height #^ bool cached]
    (import android.graphics.Matrix [Matrix])
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.image.ImageCache [ImageCache])
    (setv image NullImage.NULL_IMAGE)
    (if cached
      (setv image (imageCache.get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))) width height))
      (setv image (imageCache.get self.commonStrings.CREATE_IMAGE width height)))
    (if (java_predicate image "isMutable")
      (do
        (setv matrix (Matrix))
        (self.scale image matrix scaleX scaleY)
        (. (image.getGraphics) (drawImage originalImage 0 0 self.anchor))
        (return image))
      (raise (Exception "Not Mutable")))
    None)
  (defn scale [self #^ Image image #^ Matrix matrix #^ float scaleX #^ float scaleY]
    (import android.graphics.Canvas [Canvas])
    (import android.graphics.Matrix [Matrix])
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (matrix.setScale scaleX scaleY)
    (setv canvas (image.getCanvas))
    (canvas.concat matrix)
    None))

; from android.graphics.Bitmap import Bitmap
; from android.graphics.Canvas import Canvas
; from android.graphics.Matrix import Matrix
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.graphics.Anchor import Anchor
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.microemu.android.device.AndroidImageInterface import AndroidImageInterface
(defn _ImageScaleUtil_instance []
  (return (ImageScaleUtil)))

(lazy_static ImageScaleUtil "instance" _ImageScaleUtil_instance)

