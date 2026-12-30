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
; package org.allbinary.emulator.device
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.emulator.device.TrueTypeFontUtilBase [TrueTypeFontUtilBase])
(defclass [java_inherited_overloads] TrueTypeFontUtil [TrueTypeFontUtilBase]
  (setv #^ TrueTypeFontUtil instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "fontImage" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.image.opengles.OpenGLESImage [OpenGLESImage])
    (setv self.fontImage OpenGLESImage.NULL_OPENGL_IMAGE)
    None)
  (defn [staticmethod] getInstance []
    (return TrueTypeFontUtil.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__ 1))
    (__class__._init_fields self)
    None)
  (defn getAsTextureSize [self #^ int textureSize]
    (raise (RuntimeError)))
  (defn getCellSize [self #^ int cellSize]
    (raise (RuntimeError)))
  (defn getFontBitmap [self #^ str filename #^ int fontSize #^ int cellSize #^ BasicColor basicColor]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (raise (RuntimeError)))
  (defn saveFontAtlasAsFile [self]
    None)
  (defn getFontBitmapGL [self #^ GL10 gl #^ str filename #^ int cellSize #^ BasicColor basicColor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (raise (RuntimeError)))
  (defn getFontWidths [self #^ str filename #^ int fontSize]
    (raise (RuntimeError))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.image.opengles.OpenGLESImage import OpenGLESImage
(defn _TrueTypeFontUtil_instance []
  (return (TrueTypeFontUtil)))

(lazy_static TrueTypeFontUtil "instance" _TrueTypeFontUtil_instance)

