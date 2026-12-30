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
(defclass PaintableToImageUtil []
  (setv #^ PaintableToImageUtil instance None)
  (defn [staticmethod] getImage [#^ PaintableInterface paintableInterface #^ int width #^ int height]
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
    (setv image (. (GameFeatureImageCacheFactory.getInstance) (get (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type PaintableToImageUtil.instance))) width height)))
    (setv graphics (image.getGraphics))
    (paintableInterface.paint graphics)
    (return image)))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface
(defn _PaintableToImageUtil_instance []
  (return (PaintableToImageUtil)))

(lazy_static PaintableToImageUtil "instance" _PaintableToImageUtil_instance)

