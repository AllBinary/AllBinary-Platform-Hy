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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AlphaBaseProcessor []
  (setv #^ AlphaBaseProcessor instance None)
  (defn [staticmethod] getInstance []
    (return AlphaBaseProcessor.instance))
  (defn setAlpha [self imageModifierUtil originalImage imageToShow alpha]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.media.image.ImageModifierUtil [ImageModifierUtil])
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.media.image.ImageModifierUtil import ImageModifierUtil
(defn _AlphaBaseProcessor_instance []
  (return (AlphaBaseProcessor)))

(lazy_static AlphaBaseProcessor "instance" _AlphaBaseProcessor_instance)

