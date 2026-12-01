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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageToRotationImageArrayUtil []
  (setv #^ ImageToRotationImageArrayUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageToRotationImageArrayUtil.instance))
  (defn __init__ [self]
    None)
  (defn generate [self image angleIncrement totalAngle]
    (import org.allbinary.media.image.ImageRotationUtil [ImageRotationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (setv imageRotationUtil (ImageRotationUtil.getInstance))
    (setv totalFrames (int (/ totalAngle angleIncrement)))
    (setv imageArray (* [None] totalFrames))
    (setv (get imageArray 0) image)
    (for [index (range 1 totalFrames)]
      (setv (get imageArray index) (imageRotationUtil.createRotatedImage image (* index angleIncrement))))
    (return imageArray)))

; from javax.microedition.lcdui.Image import Image
(defn _ImageToRotationImageArrayUtil_instance []
  (return (ImageToRotationImageArrayUtil)))

(lazy_static ImageToRotationImageArrayUtil "instance" _ImageToRotationImageArrayUtil_instance)

