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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageScaleUtil []
  (setv #^ ImageScaleUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageScaleUtil.instance))
  (defn __init__ [self]
    None)
  (defn createImage2 [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleNominatorX #^ float scaleDenominatorX #^ float scaleNominatorY #^ float scaleDenominatorY #^ bool cached]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (return (self.createImage3 imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached True)))
  (defn createImage3 [self #^ ImageCache imageCache #^ Image originalImage #^ float scaleNominatorX #^ float scaleDenominatorX #^ float scaleNominatorY #^ float scaleDenominatorY #^ bool cached #^ bool mutable]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.ImageCache [ImageCache])
    (return originalImage)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.ImageCache import ImageCache
(defn _ImageScaleUtil_instance []
  (return (ImageScaleUtil)))

(lazy_static ImageScaleUtil "instance" _ImageScaleUtil_instance)

