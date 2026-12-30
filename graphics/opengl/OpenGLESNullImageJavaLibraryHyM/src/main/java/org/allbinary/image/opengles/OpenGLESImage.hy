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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.lcdui.Image [Image])
(import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface [OpenGLSurfaceChangedInterface])
;OpenGLESNullImageJavaLibrary
(defclass [java_inherited_overloads] OpenGLESImage [#* (java_bases Image OpenGLSurfaceChangedInterface)]
  (setv #^ OpenGLESImage NULL_OPENGL_IMAGE None)
  (setv #^ BasicArrayList texture2dList None)
  (setv #^ int TYPE 4)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "textureFactory" None))
    (. (vars self) (setdefault "openGLBitmap" None))
    (. (vars self) (setdefault "openGLESImageProperties" None))
    (. (vars self) (setdefault "imageProcessor" None))
    (. (vars self) (setdefault "openGLESImageTranslate" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "textureFactory" (vars self))
      (setv self.textureFactory None))
    (when (not-in "openGLBitmap" (vars self))
      (setv self.openGLBitmap None))
    (setv self.openGLESImageProperties (OpenGLESImageProperties))
    (setv self.imageProcessor (OpenGLESImageProcessor.getInstance))
    (setv self.openGLESImageTranslate (OpenGLESImageTranslate.getInstance))
    None)
  (defn __init__ [self #^ Image image #^ PlatformBitmapBaseFactory bitmapFactory #^ PlatformTextureBaseFactory textureFactory]
    (__class__._java_defaults self)
    (import org.allbinary.platform.graphics.PlatformBitmapBaseFactory [PlatformBitmapBaseFactory])
    (import org.allbinary.platform.opengles.PlatformTextureBaseFactory [PlatformTextureBaseFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.openGLBitmap (bitmapFactory.createBitmap image))
    (setv self.textureFactory textureFactory)
    None)
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn initTexture [self #^ GL10 gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (return False))
  (defn drawRegion [self #^ GL10 gl #^ int viewHeight #^ float x_src #^ float y_src #^ float width #^ float height #^ int x #^ int y #^ int z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn draw [self #^ GL10 gl #^ int x #^ int y #^ int z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn getType [self]
    (return OpenGLESImage.TYPE)))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.platform.graphics.PlatformBitmapBase import PlatformBitmapBase
; from org.allbinary.platform.graphics.PlatformBitmapBaseFactory import PlatformBitmapBaseFactory
; from org.allbinary.platform.opengles.PlatformTextureBaseFactory import PlatformTextureBaseFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.image.opengles.OpenGLESImageProperties [OpenGLESImageProperties])
(import org.allbinary.image.opengles.OpenGLESImageProcessor [OpenGLESImageProcessor])
(import org.allbinary.image.opengles.OpenGLESImageTranslate [OpenGLESImageTranslate])
(defn _OpenGLESImage_NULL_OPENGL_IMAGE []
  (import javax.microedition.lcdui.NullImage [NullImage])
  (import org.allbinary.platform.graphics.PlatformBitmapBaseFactory [PlatformBitmapBaseFactory])
  (import org.allbinary.platform.opengles.PlatformTextureBaseFactory [PlatformTextureBaseFactory])
  (return (OpenGLESImage NullImage.NULL_IMAGE PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY)))

(lazy_static OpenGLESImage "NULL_OPENGL_IMAGE" _OpenGLESImage_NULL_OPENGL_IMAGE)
(defn _OpenGLESImage_texture2dList []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static OpenGLESImage "texture2dList" _OpenGLESImage_texture2dList)

