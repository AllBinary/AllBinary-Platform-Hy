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
  (defn setColor [self unusedOriginalImage image imageIndex basicColor]
    (import android.graphics.PorterDuff [PorterDuff])
    (import android.graphics.PorterDuffColorFilter [PorterDuffColorFilter])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.paint.setColorFilter (PorterDuffColorFilter (int basicColor) PorterDuff.Mode.SRC_IN))
    None)
  (defn changeColor [self unusedOriginalImage image imageIndex basicColor]
    (import android.graphics.PorterDuff [PorterDuff])
    (import android.graphics.PorterDuffColorFilter [PorterDuffColorFilter])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.paint.setColorFilter (PorterDuffColorFilter (int basicColor) PorterDuff.Mode.SRC_IN))
    None)
  (defn setAlpha [self originalImage image imageIndex alphaInt]
    (import javax.microedition.lcdui.Image [Image])
    (when (!= alphaInt (self.paint.getAlpha))
      (self.paint.setAlpha alphaInt))
    None)
  (defn getImageArray [self originalImageArray]
    (import javax.microedition.lcdui.Image [Image])
    (return originalImageArray))
  (defn handleImage [self imageArray index image]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn reset [self]
    None))

; from android.graphics.Paint import Paint
; from android.graphics.PorterDuff import PorterDuff
; from android.graphics.PorterDuffColorFilter import PorterDuffColorFilter
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.graphics.color.BasicColor import BasicColor

