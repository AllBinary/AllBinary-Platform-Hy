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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnimationFrameToImageUtil []
  (setv #^ AnimationFrameToImageUtil instance None)
  (defn [staticmethod] getInstance []
    (return AnimationFrameToImageUtil.instance))
  (defn getInstanceTranslate [self width height animationInterface]
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type AnimationFrameToImageUtil.instance))) (>> (int (* width 3)) (& (int 1) 31)) (>> (int (* height 3)) (& (int 1) 31)))))
    (setv graphics (image.getGraphics))
    (setv tranlateX (>> (int width) (& (int 2) 31)))
    (setv tranlateY (>> (int height) (& (int 2) 31)))
    (graphics.translate tranlateX tranlateY)
    (animationInterface.paintXY graphics 0 0)
    (graphics.translate (- tranlateX) (- tranlateY))
    (return image))
  (defn getInstanceWH [self width height animationInterface]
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

