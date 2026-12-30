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
; package org.allbinary.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnimationFrameToImageUtil []
  (setv #^ AnimationFrameToImageUtil instance None)
  (defn [staticmethod] getInstance []
    (return AnimationFrameToImageUtil.instance))
  (defn getInstanceTranslate [self #^ int width #^ int height #^ Animation animationInterface]
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type AnimationFrameToImageUtil.instance))) (>> (int (if (and (<= (setx _jw (* width 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int 1) 31)) (>> (int (if (and (<= (setx _jw (* height 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int 1) 31)))))
    (setv graphics (image.getGraphics))
    (setv tranlateX (>> (int width) (& (int 2) 31)))
    (setv tranlateY (>> (int height) (& (int 2) 31)))
    (graphics.translate tranlateX tranlateY)
    (animationInterface.paintXY graphics 0 0)
    (graphics.translate (if (and (<= (setx _jw (- tranlateX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- tranlateY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (return image))
  (defn getInstanceWH [self #^ int width #^ int height #^ Animation animationInterface]
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type AnimationFrameToImageUtil.instance))) width height)))
    (setv graphics (image.getGraphics))
    (animationInterface.paintXY graphics 0 0)
    (return image)))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
(defn _AnimationFrameToImageUtil_instance []
  (return (AnimationFrameToImageUtil)))

(lazy_static AnimationFrameToImageUtil "instance" _AnimationFrameToImageUtil_instance)

