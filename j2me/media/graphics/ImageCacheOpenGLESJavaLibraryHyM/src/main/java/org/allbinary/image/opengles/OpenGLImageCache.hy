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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.image.ImageCache [ImageCache])
;ImageCacheOpenGLESJavaLibrary
(defclass [java_inherited_overloads] OpenGLImageCache [ImageCache]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageCache" None))
    (. (vars self) (setdefault "preResourceImageUtil" None))
    (. (vars self) (setdefault "gl" None))
    (. (vars self) (setdefault "lock" None))
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "renderer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.device.NullGL10 [NullGL10])
    (import org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3 [AllBinaryRendererBase3])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.imageCache (ImageCacheFactory.getInstance))
    (setv self.preResourceImageUtil (PreResourceImageUtil.getInstance))
    (setv self.gl NullGL10.NULL_GL10)
    (setv self.lock (SynchObject))
    (setv self.list_ (BasicArrayListD))
    (setv self.renderer (AllBinaryRendererBase3))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn addListener [self #^ object renderer]
    (import org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3 [AllBinaryRendererBase3])
    (setv self.renderer renderer)
    None)
  (defn update [self #^ GL10 gl]
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (setv self.gl gl)
    (with [(java_monitor self.lock)]
      (for [index (range (if (and (<= (setx _jw (- (self.list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (setv openGLESImage (get self.list_.objectArray index))
        (when (is-not openGLESImage OpenGLESImage.NULL_OPENGL_IMAGE)
          (openGLESImage.set gl))))
    None)
  (defn createImage [self #^ str caller #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv textureSize width)
    (when (> height width)
      (setv textureSize height))
    (while (!= (if (>= textureSize 0) (% textureSize 4) (- (% (- textureSize) 4))) 0)
      (setv textureSize (if (!= textureSize 2147483647) (+ textureSize 1) (- 2147483648))))
    (setv width textureSize)
    (setv height textureSize)
    (setv image2 (self.imageCache.get caller width height))
    (setv image (self.preResourceImageUtil.encapsulate image2))
    (with [(java_monitor self.lock)]
      (when (is-not image NullImage.NULL_IMAGE)
        (self.list_.add image)))
    (return image))
  (defn createImageFromInputStream [self #^ object key #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv cachedImage (self.imageCache.getWithKey key))
    (setv image (self.preResourceImageUtil.encapsulate cachedImage))
    (with [(java_monitor self.lock)]
      (when (is-not image NullImage.NULL_IMAGE)
        (self.list_.add image)))
    (return image))
  (defn getGlP [self]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (return self.gl))
  (defn init [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (try
      (with [(java_monitor self.lock)]
        (when (self.list_.contains image)
          (raise (RuntimeError)))
        (self.list_.add image))
      (self.renderer.add image)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))
    None))

; from java.io.InputStream import InputStream
; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.device.NullGL10 import NullGL10
; from org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3 import AllBinaryRendererBase3
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
; from org.allbinary.image.PreResourceImageUtil import PreResourceImageUtil
; from org.allbinary.thread.SynchObject import SynchObject

