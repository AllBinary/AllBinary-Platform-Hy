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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.image.opengles.OpenGLImageFactory [OpenGLImageFactory])
(defclass [java_inherited_overloads] OpenGLESGL11ExtImageFactory [OpenGLImageFactory]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getInstance [self #^ Image image #^ PlatformBitmapBaseFactory bitmapFactory #^ PlatformTextureBaseFactory textureFactory]
    (import org.allbinary.image.opengles.OpenGLESGL11ExtImage [OpenGLESGL11ExtImage])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.platform.graphics.PlatformBitmapBaseFactory [PlatformBitmapBaseFactory])
    (import org.allbinary.platform.opengles.PlatformTextureBaseFactory [PlatformTextureBaseFactory])
    (return (OpenGLESGL11ExtImage image bitmapFactory textureFactory))))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.platform.graphics.PlatformBitmapBaseFactory import PlatformBitmapBaseFactory
; from org.allbinary.platform.opengles.PlatformTextureBaseFactory import PlatformTextureBaseFactory

