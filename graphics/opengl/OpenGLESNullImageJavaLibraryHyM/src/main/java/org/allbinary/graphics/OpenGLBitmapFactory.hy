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
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.ARGB_8888 (OpenGLBitmapConfig (. (NullUtil.getInstance) NULL_OBJECT)))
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
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (OpenGLBitmap (. (NullUtil.getInstance) NULL_OBJECT))))
  (defn decodeStream [self #^ InputStream inputStream]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (OpenGLBitmap (. (NullUtil.getInstance) NULL_OBJECT))))
  (defn createBitmap_j1 [self #^ Image image]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.platform.graphics.PlatformBitmapBase [PlatformBitmapBase])
    (return (OpenGLBitmap (. (NullUtil.getInstance) NULL_OBJECT))))
  (defn createBitmap [self #* args]
    (setv implementation (__class__.__dict__.get (+ "createBitmap_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (createBitmap #* args)))))

; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.platform.graphics.PlatformBitmapBase import PlatformBitmapBase
(import org.allbinary.graphics.OpenGLBitmapConfig [OpenGLBitmapConfig])
(defn _OpenGLBitmapFactory_instance []
  (return (OpenGLBitmapFactory)))

(lazy_static OpenGLBitmapFactory "instance" _OpenGLBitmapFactory_instance)

