;
; AllBinary Open License Version 1
; Copyright (c) 2023 AllBinary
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
    (import javax.microedition.lcdui.Image [Image])
    (setv sourceWidth (image.getWidth))
    (setv sourceHeight (image.getHeight))
    (setv originalData (* [0] (* (image.getWidth) (image.getHeight))))
    (image.getRGB originalData 0 (image.getWidth) 0 0 (image.getWidth) (image.getHeight))
    (setv scaledData (* [0] (* width height)))
    (setv heightRatioFactor (int (/ (* 8 sourceHeight) height)))
    (setv widthRatioFactor (int (/ (* 8 sourceWidth) width)))
    (setv scaledIndex (- (len scaledData) 1))
    (setv dx 0)
    (setv dy 0)
    (setv index height)
    (while (>= (setx index (- index 1)) 0)
      (setv dy (>> (int (* index heightRatioFactor)) (& (int 3) 31)))
      (setv index2 width)
      (while (>= (setx index2 (- index2 1)) 0)
        (setv dx (>> (int (* index2 widthRatioFactor)) (& (int 3) 31)))
        (setv (get scaledData (+ (setx scaledIndex (- scaledIndex 1)) 1)) (get originalData (+ (* sourceWidth dy) dx)))))
    (setv scaledImage (Image.createRGBImage scaledData width height True))
    (return scaledImage)))

; from javax.microedition.lcdui.Image import Image
(defn _ImageJ2MEScaleUtil_instance []
  (return (ImageJ2MEScaleUtil)))

(lazy_static ImageJ2MEScaleUtil "instance" _ImageJ2MEScaleUtil_instance)

