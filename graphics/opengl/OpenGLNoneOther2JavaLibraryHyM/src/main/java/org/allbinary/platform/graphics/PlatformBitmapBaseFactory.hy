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
(defclass PlatformBitmapBaseFactory []
  (setv #^ PlatformBitmapBaseFactory NULL_PLATFORM_BITMAP_BASE_FACTORY None)
  (defn createBitmap [self #^ Image image]
    (import org.allbinary.platform.graphics.PlatformBitmapBase [PlatformBitmapBase])
    (import javax.microedition.lcdui.Image [Image])
    (return PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE)))

; from javax.microedition.lcdui.Image import Image
(defn _PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORY []
  (return (PlatformBitmapBaseFactory)))

(lazy_static PlatformBitmapBaseFactory "NULL_PLATFORM_BITMAP_BASE_FACTORY" _PlatformBitmapBaseFactory_NULL_PLATFORM_BITMAP_BASE_FACTORY)

