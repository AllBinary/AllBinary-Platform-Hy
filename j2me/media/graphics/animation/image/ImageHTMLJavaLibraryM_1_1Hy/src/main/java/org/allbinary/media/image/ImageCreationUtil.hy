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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageCreationUtil []
  (setv #^ ImageCreationUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageCreationUtil.instance))
  (defn __init__ [self]
    None)
  (defn createImageWH [self width height]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))) width height)))
    (return image))
  (defn createImage [self width height maxScaleX maxScaleY]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))) (+ (int (* (float width) maxScaleX)) 1) (+ (int (* (float height) maxScaleY)) 1))))
    (return image)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
(defn _ImageCreationUtil_instance []
  (return (ImageCreationUtil)))

(lazy_static ImageCreationUtil "instance" _ImageCreationUtil_instance)

