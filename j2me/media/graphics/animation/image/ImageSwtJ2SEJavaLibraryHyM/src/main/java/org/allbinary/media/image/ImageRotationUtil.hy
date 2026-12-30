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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageRotationUtil []
  (setv #^ ImageRotationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (setv self.imageSwtRotationUtil (ImageSwtRotationUtil.getInstance))
    (setv self.features (Features.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageRotationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn rotateImage [self #^ Image originalImage #^ Image image #^ int totalAngle]
    (import org.allbinary.media.image.SwtOpenGLESImageBridge [SwtOpenGLESImageBridge])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.eclipse.swt.graphics.GC [GC])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (setv originalImage2 originalImage)
    (when (self.features.isFeature (. (OpenGLFeatureFactory.getInstance) OPENGL))
      (if (>= (image.getType) OpenGLESImage.TYPE)
        (do
          (setv openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
          (setv openGLESImage.openGLESImageProperties.angle totalAngle)
          (return))
        (PreLogUtil.put (+ "OpenGL but image is: " (java_str image) " type: " (java_str (image.getType))) self "rotateImage")))
    (setv originalSwtImage (originalImage2.getImage))
    (setv gc None)
    (setv copySwtImage None)
    (if (java_predicate image "isMutable")
      (do
        (setv swtImage image)
        (setv copySwtImage (swtImage.getImage))
        (setv gc (swtImage.getGc))
        (self.imageSwtRotationUtil.rotateImage originalSwtImage copySwtImage gc totalAngle))
      (PreLogUtil.put (+ "No rotation for: " (if (is-not (setx _js (str image)) None) _js "null")) self "rotateImage"))
    None)
  (defn createRotatedImage [self #^ Image originalImage #^ int rotationInDegrees]
    (import javax.microedition.lcdui.Image [Image])
    (return originalImage)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.eclipse.swt.graphics.GC import GC
; from org.microemu.device.swt.SwtImmutableImage import SwtImmutableImage
; from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
(import org.allbinary.media.image.ImageSwtRotationUtil [ImageSwtRotationUtil])
(defn _ImageRotationUtil_instance []
  (return (ImageRotationUtil)))

(lazy_static ImageRotationUtil "instance" _ImageRotationUtil_instance)

