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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageJ2MEScaleUtil []
  (setv #^ ImageJ2MEScaleUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageJ2MEScaleUtil.instance))
  (defn __init__ [self]
    None)
  (defn scaleArray [self images width height]
    (import javax.microedition.lcdui.Image [Image])
    (setv scaledImages (* [None] (len images)))
    (setv index (len images))
    (while (>= (setx index (- index 1)) 0)
      (setv (get scaledImages index) (self.scale (get images index) width height)))
    (return scaledImages))
  (defn scale [self image width height]
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (import javax.microedition.lcdui.Image [Image])
    (setv scaledImage (. (ImageCopyUtil.getInstance) (createImageWH image width height True)))
    (return scaledImage)))

; from javax.microedition.lcdui.Image import Image
(defn _ImageJ2MEScaleUtil_instance []
  (return (ImageJ2MEScaleUtil)))

(lazy_static ImageJ2MEScaleUtil "instance" _ImageJ2MEScaleUtil_instance)

