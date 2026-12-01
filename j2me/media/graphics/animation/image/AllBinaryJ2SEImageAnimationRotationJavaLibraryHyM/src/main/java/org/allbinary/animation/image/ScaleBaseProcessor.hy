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
(defclass ScaleBaseProcessor []
  (setv #^ ScaleBaseProcessor instance None)
  (defn [staticmethod] getInstance []
    (return ScaleBaseProcessor.instance))
  (defn update [self originalImage originalImageArray imageToShowArray index scaleX scaleY maxScaleX maxScaleY]
    (import javax.microedition.lcdui.Image [Image])
    None))

; from javax.microedition.lcdui.Image import Image
(defn _ScaleBaseProcessor_instance []
  (return (ScaleBaseProcessor)))

(lazy_static ScaleBaseProcessor "instance" _ScaleBaseProcessor_instance)

