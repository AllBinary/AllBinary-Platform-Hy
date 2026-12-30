; Generated Code Do Not Modify
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.platform.graphics.PlatformBitmapBase [PlatformBitmapBase])
(defclass [java_inherited_overloads] OpenGLBitmap [PlatformBitmapBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "bitmap" None))
    None)
  (defn _init_fields [self]
    (when (not-in "bitmap" (vars self))
      (setv self.bitmap None))
    None)
  (defn __init__ [self #^ object bitmap]
    (__class__._java_defaults self)
    (import android.graphics.Bitmap [Bitmap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.bitmap bitmap)
    None)
  (defn getPixels [self #^ (get list int) pixels #^ int offset #^ int stride #^ int x #^ int y #^ int width #^ int height]
    (self.bitmap.getPixels pixels offset stride x y width height)
    None)
  (defn setPixels [self #^ (get list int) pixels #^ int offset #^ int stride #^ int x #^ int y #^ int width #^ int height]
    (self.bitmap.setPixels pixels offset stride x y width height)
    None)
  (defn getWidth [self]
    (return (self.bitmap.getWidth)))
  (defn getHeight [self]
    (return (self.bitmap.getHeight)))
  (defn recycle [self]
    (self.bitmap.recycle)
    None))

; from android.graphics.Bitmap import Bitmap

