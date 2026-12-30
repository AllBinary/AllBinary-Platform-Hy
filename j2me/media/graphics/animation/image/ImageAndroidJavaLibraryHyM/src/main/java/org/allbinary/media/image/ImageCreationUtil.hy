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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageCreationUtil []
  (setv #^ ImageCreationUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageCreationUtil.instance))
  (defn __init__ [self]
    None)
  (defn createImageWH [self #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))) width height)))
    (return image))
  (defn createImage [self #^ int width #^ int height #^ float maxScaleX #^ float maxScaleY]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))) (if (and (<= (setx _jw (+ (java_d2i (* (float width) maxScaleX)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ (java_d2i (* (float height) maxScaleY)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (return image)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
(defn _ImageCreationUtil_instance []
  (return (ImageCreationUtil)))

(lazy_static ImageCreationUtil "instance" _ImageCreationUtil_instance)

