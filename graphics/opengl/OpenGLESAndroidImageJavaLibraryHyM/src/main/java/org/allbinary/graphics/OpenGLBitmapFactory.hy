; Generated Code Do Not Modify
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.platform.graphics.PlatformBitmapBaseFactory [PlatformBitmapBaseFactory])
(defclass [java_inherited_overloads] OpenGLBitmapFactory [PlatformBitmapBaseFactory]
  (setv #^ OpenGLBitmapFactory instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "ARGB_8888" None))
    None)
  (defn _init_fields [self]
    (import android.graphics.Bitmap [Bitmap])
    (setv self.ARGB_8888 (OpenGLBitmapConfig Bitmap.Config.ARGB_8888))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLBitmapFactory.instance))
  (defn createBitmap_j3 [self #^ int width #^ int height #^ OpenGLBitmapConfig config]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (import android.graphics.Bitmap [Bitmap])
    (return (OpenGLBitmap (Bitmap.createBitmap width height config.bitmapConfig))))
  (defn decodeStream [self #^ InputStream inputStream]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (import java.io.InputStream [InputStream])
    (import android.graphics.BitmapFactory [BitmapFactory])
    (return (OpenGLBitmap (BitmapFactory.decodeStream inputStream))))
  (defn createBitmap_j1 [self #^ Image image]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.platform.graphics.PlatformBitmapBase [PlatformBitmapBase])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (return (OpenGLBitmap (image.getBitmap))))
  (defn createBitmap [self #* args]
    (setv implementation (__class__.__dict__.get (+ "createBitmap_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (createBitmap #* args)))))

; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Image import Image
; from android.graphics.Bitmap import Bitmap
; from android.graphics.BitmapFactory import BitmapFactory
; from java.io.IOException import IOException
; from org.allbinary.platform.graphics.PlatformBitmapBase import PlatformBitmapBase
; from org.microemu.android.device.AndroidImageInterface import AndroidImageInterface
(import org.allbinary.graphics.OpenGLBitmapConfig [OpenGLBitmapConfig])
(defn _OpenGLBitmapFactory_instance []
  (return (OpenGLBitmapFactory)))

(lazy_static OpenGLBitmapFactory "instance" _OpenGLBitmapFactory_instance)

