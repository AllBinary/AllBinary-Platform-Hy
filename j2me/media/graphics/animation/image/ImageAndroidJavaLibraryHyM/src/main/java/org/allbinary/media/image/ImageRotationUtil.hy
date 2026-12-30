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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageRotationUtil []
  (setv #^ ImageRotationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.Anchor [Anchor])
    (import android.graphics.Matrix [Matrix])
    (setv self.matrix (Matrix))
    (setv self.anchor Anchor.TOP_LEFT)
    None)
  (defn [staticmethod] getInstance []
    (return ImageRotationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn createRotatedImage [self #^ Image originalImage #^ int rotationInDegrees]
    (import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (import android.graphics.Bitmap [Bitmap])
    (import android.graphics.Canvas [Canvas])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (setv image (. (ImageCreationUtil.getInstance) (createImageWH (originalImage.getWidth) (originalImage.getHeight))))
    (if (java_predicate image "isMutable")
      (do
        (setv bitmap (image.getBitmap))
        (setv width (bitmap.getWidth))
        (setv height (bitmap.getHeight))
        (self.matrix.setRotate (float rotationInDegrees) (float (>> (int width) (& (int 1) 31))) (float (>> (int height) (& (int 1) 31))))
        (setv canvas (image.getCanvas))
        (canvas.concat self.matrix)
        (. (image.getGraphics) (drawImage originalImage 0 0 self.anchor))
        (return image))
      (raise (Exception "Not Mutable")))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.Anchor import Anchor
; from android.graphics.Bitmap import Bitmap
; from android.graphics.Canvas import Canvas
; from android.graphics.Matrix import Matrix
; from org.microemu.android.device.AndroidImageInterface import AndroidImageInterface
(defn _ImageRotationUtil_instance []
  (return (ImageRotationUtil)))

(lazy_static ImageRotationUtil "instance" _ImageRotationUtil_instance)

