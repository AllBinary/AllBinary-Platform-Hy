; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageModifierUtil []
  (defn _init_fields [self]
    (import android.graphics.Paint [Paint])
    (setv self.paint (Paint Paint.ANTI_ALIAS_FLAG))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstanceOrCreate []
    (return (ImageModifierUtil)))
  (defn setColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import android.graphics.PorterDuff [PorterDuff])
    (import android.graphics.PorterDuffColorFilter [PorterDuffColorFilter])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.paint.setColorFilter (PorterDuffColorFilter (int basicColor) PorterDuff.Mode.SRC_IN))
    None)
  (defn changeColor [self #^ Image unusedOriginalImage #^ Image image #^ int imageIndex #^ BasicColor basicColor]
    (import android.graphics.PorterDuff [PorterDuff])
    (import android.graphics.PorterDuffColorFilter [PorterDuffColorFilter])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.paint.setColorFilter (PorterDuffColorFilter (int basicColor) PorterDuff.Mode.SRC_IN))
    None)
  (defn setAlpha [self #^ Image originalImage #^ Image image #^ int imageIndex #^ int alphaInt]
    (import javax.microedition.lcdui.Image [Image])
    (when (!= alphaInt (self.paint.getAlpha))
      (self.paint.setAlpha alphaInt))
    None)
  (defn getImageArray [self #^ (get list Image) originalImageArray]
    (import javax.microedition.lcdui.Image [Image])
    (return originalImageArray))
  (defn handleImage [self #^ (get list Image) imageArray #^ int index #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn reset [self]
    None))

; from android.graphics.Paint import Paint
; from android.graphics.PorterDuff import PorterDuff
; from android.graphics.PorterDuffColorFilter import PorterDuffColorFilter
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.color.BasicColor import BasicColor

