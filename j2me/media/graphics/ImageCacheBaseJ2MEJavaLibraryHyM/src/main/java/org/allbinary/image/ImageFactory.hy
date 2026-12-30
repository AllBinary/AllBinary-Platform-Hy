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
; package org.allbinary.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;ImageCacheBaseJavaLibrary - J2ME
(defclass ImageFactory []
  (setv #^ ImageFactory instance None)
  (defn [staticmethod] getInstance []
    (return ImageFactory.instance))
  (defn createImageUrl [self #^ str url]
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImage url)))
  (defn createImage [self #^ str caller #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (return (. (MIDPUtil.getInstance) (createImageWH width height))))
  (defn createImageFromInputStream_j2 [self #^ object key #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (setv image (. (MIDPUtil.getInstance) (createImageFromInputStream inputStream)))
    (return image))
  (defn createImageFromInputStream_j1 [self #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (return (. (MIDPUtil.getInstance) (createImageFromInputStream inputStream))))
  (defn createImageFromInputStream [self #* args]
    (setv implementation (__class__.__dict__.get (+ "createImageFromInputStream_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (createImageFromInputStream #* args)))))

; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.MIDPUtil import MIDPUtil
(defn _ImageFactory_instance []
  (return (ImageFactory)))

(lazy_static ImageFactory "instance" _ImageFactory_instance)

