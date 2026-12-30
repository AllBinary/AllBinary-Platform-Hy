; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass OpenGLImageUtilBase []
  (defn paint_j3 [self #^ OpenGLBitmap alphaBitmap #^ OpenGLBitmap originalBitmap #^ int index]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (raise (RuntimeError)))
  (defn paint_j4 [self #^ OpenGLBitmap colorBitmap #^ OpenGLBitmap originalBitmap #^ int alpha #^ BasicColor basicColor]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (raise (RuntimeError)))
  (defn paint [self #* args]
    (setv implementation (__class__.__dict__.get (+ "paint_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (paint #* args))))
  (defn createImage [self #^ str name]
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (raise (RuntimeError)))
  (defn createImageFromInputStream [self #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.graphics.OpenGLBitmap [OpenGLBitmap])
    (raise (RuntimeError))))

; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from org.allbinary.graphics.OpenGLBitmap import OpenGLBitmap
; from org.allbinary.graphics.color.BasicColor import BasicColor

