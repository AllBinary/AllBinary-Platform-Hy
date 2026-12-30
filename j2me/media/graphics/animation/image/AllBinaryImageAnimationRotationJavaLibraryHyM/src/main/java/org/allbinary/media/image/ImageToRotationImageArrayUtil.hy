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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageToRotationImageArrayUtil []
  (setv #^ ImageToRotationImageArrayUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageToRotationImageArrayUtil.instance))
  (defn __init__ [self]
    None)
  (defn generate [self #^ Image image #^ int angleIncrement #^ int totalAngle]
    (import org.allbinary.media.image.ImageRotationUtil [ImageRotationUtil])
    (import javax.microedition.lcdui.Image [Image])
    (setv imageRotationUtil (ImageRotationUtil.getInstance))
    (setv totalFrames (java_idiv totalAngle angleIncrement))
    (setv imageArray (* [None] totalFrames))
    (setv (get imageArray 0) image)
    (for [index (range 1 totalFrames)]
      (setv (get imageArray index) (imageRotationUtil.createRotatedImage image (if (and (<= (setx _jw (* index angleIncrement)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (return imageArray)))

; from javax.microedition.lcdui.Image import Image
(defn _ImageToRotationImageArrayUtil_instance []
  (return (ImageToRotationImageArrayUtil)))

(lazy_static ImageToRotationImageArrayUtil "instance" _ImageToRotationImageArrayUtil_instance)

