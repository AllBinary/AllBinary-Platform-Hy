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
; package org.allbinary.platform.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlatformBitmapBase []
  (setv #^ PlatformBitmapBase NULL_PLATFORM_BITMAP_BASE None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv self.alpha 255)
    (setv self.basicColor (. (BasicColorFactory.getInstance) NULL_COLOR))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getWidth [self]
    (return 0))
  (defn getHeight [self]
    (return 0))
  (defn getImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (return NullImage.NULL_IMAGE)))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
(defn _PlatformBitmapBase_NULL_PLATFORM_BITMAP_BASE []
  (return (PlatformBitmapBase)))

(lazy_static PlatformBitmapBase "NULL_PLATFORM_BITMAP_BASE" _PlatformBitmapBase_NULL_PLATFORM_BITMAP_BASE)

