; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageJ2MEScaleUtil []
  (setv #^ ImageJ2MEScaleUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageJ2MEScaleUtil.instance))
  (defn __init__ [self]
    None)
  (defn scaleArray [self #^ (get list Image) images #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (setv scaledImages (* [None] (len images)))
    (setv index (len images))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv (get scaledImages index) (self.scale (get images index) width height)))
    (return scaledImages))
  (defn scale [self #^ Image image #^ int width #^ int height]
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (import javax.microedition.lcdui.Image [Image])
    (setv scaledImage (. (ImageCopyUtil.getInstance) (createImageWH image width height True)))
    (return scaledImage)))

; from javax.microedition.lcdui.Image import Image
(defn _ImageJ2MEScaleUtil_instance []
  (return (ImageJ2MEScaleUtil)))

(lazy_static ImageJ2MEScaleUtil "instance" _ImageJ2MEScaleUtil_instance)

