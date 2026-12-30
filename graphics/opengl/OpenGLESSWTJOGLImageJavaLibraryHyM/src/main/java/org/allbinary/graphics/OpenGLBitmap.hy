; Generated Code Do Not Modify
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.platform.graphics.PlatformBitmapBase [PlatformBitmapBase])
(defclass [java_inherited_overloads] OpenGLBitmap [PlatformBitmapBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "image" None))
    None)
  (defn _init_fields [self]
    (when (not-in "image" (vars self))
      (setv self.image None))
    None)
  (defn __init__ [self #^ object bitmap]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.image bitmap)
    None)
  (defn getImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.image))
  (defn getDepth [self]
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (if (java_predicate self.image "isMutable")
      (do
        (setv mutableImage self.image)
        (return (mutableImage.getDepth)))
      (do
        (setv immutableImage self.image)
        (return (immutableImage.getDepth))))
    None)
  (defn getPixels [self #^ (get list int) pixels #^ int offset #^ int stride #^ int x #^ int y #^ int width #^ int height]
    (import org.microemu.device.swt.SwtImmutableImage [SwtImmutableImage])
    (import org.microemu.device.swt.SwtMutableImage [SwtMutableImage])
    (if (java_predicate self.image "isMutable")
      (do
        (setv mutableImage self.image)
        (mutableImage.getRGB pixels offset stride x y width height))
      (do
        (setv immutableImage self.image)
        (immutableImage.getRGB pixels offset stride x y width height)))
    None)
  (defn setPixels [self #^ (get list int) pixels #^ int offset #^ int stride #^ int x #^ int y #^ int width #^ int height]
    (self.image.setRGB2 pixels offset height x y width height)
    None)
  (defn getWidth [self]
    (return (self.image.getWidth)))
  (defn getHeight [self]
    (return (self.image.getHeight)))
  (defn recycle [self]
    (import org.allbinary.DisposalUtil [DisposalUtil])
    (. (DisposalUtil.getInstance) (disposeImage self.image))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.DisposalUtil import DisposalUtil
; from org.microemu.device.swt.SwtImmutableImage import SwtImmutableImage
; from org.microemu.device.swt.SwtMutableImage import SwtMutableImage

