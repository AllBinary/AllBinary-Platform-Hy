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
    (import javax.microedition.lcdui.Image [Image])
    (setv sourceWidth (image.getWidth))
    (setv sourceHeight (image.getHeight))
    (setv originalData (* [0] (* (image.getWidth) (image.getHeight))))
    (image.getRGB originalData 0 (image.getWidth) 0 0 (image.getWidth) (image.getHeight))
    (setv scaledData (* [0] (- (& (+ (* width height) 0x80000000) 0xffffffff) 0x80000000)))
    (setv heightRatioFactor (java_idiv (if (and (<= (setx _jw (* 8 sourceHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) height))
    (setv widthRatioFactor (java_idiv (if (and (<= (setx _jw (* 8 sourceWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) width))
    (setv scaledIndex (if (and (<= (setx _jw (- (len scaledData) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv dx 0)
    (setv dy 0)
    (setv index height)
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv dy (>> (int (if (and (<= (setx _jw (* index heightRatioFactor)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int 3) 31)))
      (setv index2 width)
      (while (>= (setx index2 (if (> index2 (- 1073741823)) (- index2 1) (if (!= index2 (- 2147483648)) (- index2 1) 2147483647))) 0)
        (setv dx (>> (int (if (and (<= (setx _jw (* index2 widthRatioFactor)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int 3) 31)))
        (setv (get scaledData (if (> scaledIndex (- 1073741823)) (+ (setx scaledIndex (- scaledIndex 1)) 1) (if (!= scaledIndex (- 2147483648)) (+ (setx scaledIndex (- scaledIndex 1)) 1) (- (setx scaledIndex 2147483647) 4294967295)))) (get originalData (+ (* sourceWidth dy) dx)))))
    (setv scaledImage (Image.createRGBImage scaledData width height True))
    (return scaledImage)))

; from javax.microedition.lcdui.Image import Image
(defn _ImageJ2MEScaleUtil_instance []
  (return (ImageJ2MEScaleUtil)))

(lazy_static ImageJ2MEScaleUtil "instance" _ImageJ2MEScaleUtil_instance)

