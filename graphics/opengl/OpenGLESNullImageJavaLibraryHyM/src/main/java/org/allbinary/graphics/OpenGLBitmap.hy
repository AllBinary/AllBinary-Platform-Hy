; Generated Code Do Not Modify
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.platform.graphics.PlatformBitmapBase [PlatformBitmapBase])
(defclass [java_inherited_overloads] OpenGLBitmap [PlatformBitmapBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "bitmap" None))
    None)
  (defn _init_fields [self]
    (when (not-in "bitmap" (vars self))
      (setv self.bitmap None))
    None)
  (defn __init__ [self bitmap]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.bitmap bitmap)
    None)
  (defn getPixels [self pixels offset stride x y width height]
    None)
  (defn setPixels [self pixels offset stride x y width height]
    None)
  (defn recycle [self]
    None))


