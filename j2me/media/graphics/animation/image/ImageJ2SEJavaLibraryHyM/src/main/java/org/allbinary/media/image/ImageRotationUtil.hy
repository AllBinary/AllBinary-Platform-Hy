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
    (setv self.imageJ2SERotationUtil (ImageJ2SERotationUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageRotationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn rotateImage [self #^ Image originalImage #^ Image image #^ int totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.microemu.device.j2se.J2SEImmutableImage [J2SEImmutableImage])
    (import org.microemu.device.j2se.J2SEMutableImage [J2SEMutableImage])
    (if (java_predicate image "isMutable")
      (do
        (setv j2seImage image)
        (setv newBufferedImage (j2seImage.getImage))
        (setv originalAwtImage None)
        (if (java_predicate originalImage "isMutable")
          (do
            (setv originalJ2SEImage originalImage)
            (setv originalAwtImage (originalJ2SEImage.getImage)))
          (do
            (setv originalJ2SEImage originalImage)
            (setv originalAwtImage (originalJ2SEImage.getImage))))
        (self.imageJ2SERotationUtil.rotateImage originalAwtImage newBufferedImage totalAngle))
      (PreLogUtil.putOE "Not Mutable" self "getRotatedImage" (Exception)))
    None)
  (defn createRotatedImage [self #^ Image originalImage #^ int rotationInDegrees]
    (import org.allbinary.media.image.ImageCreationUtil [ImageCreationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.device.j2se.J2SEImmutableImage [J2SEImmutableImage])
    (import org.microemu.device.j2se.J2SEMutableImage [J2SEMutableImage])
    (setv image (. (ImageCreationUtil.getInstance) (createImageWH (originalImage.getWidth) (originalImage.getHeight))))
    (if (java_predicate image "isMutable")
      (do
        (setv originalAwtImage None)
        (if (java_predicate originalImage "isMutable")
          (do
            (setv originalJ2SEImage originalImage)
            (setv originalAwtImage (originalJ2SEImage.getImage)))
          (do
            (setv originalJ2SEImage originalImage)
            (setv originalAwtImage (originalJ2SEImage.getImage))))
        (setv j2seImage image)
        (setv newBufferedImage (j2seImage.getImage))
        (setv bufferedImage (self.imageJ2SERotationUtil.createRotatedImage originalAwtImage newBufferedImage rotationInDegrees))
        (return image))
      (raise (Exception "Not Mutable")))
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.microemu.device.j2se.J2SEImmutableImage import J2SEImmutableImage
; from org.microemu.device.j2se.J2SEMutableImage import J2SEMutableImage
(import org.allbinary.media.image.ImageJ2SERotationUtil [ImageJ2SERotationUtil])
(defn _ImageRotationUtil_instance []
  (return (ImageRotationUtil)))

(lazy_static ImageRotationUtil "instance" _ImageRotationUtil_instance)

