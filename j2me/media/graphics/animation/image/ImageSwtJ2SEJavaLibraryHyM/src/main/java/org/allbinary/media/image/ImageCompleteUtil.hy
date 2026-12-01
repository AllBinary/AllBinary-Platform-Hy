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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageCompleteUtil []
  (setv #^ ImageCompleteUtil instance None)
  (defn [staticmethod] getInstance []
    (return ImageCompleteUtil.instance))
  (defn waitForImage [self image name]
    (import javax.microedition.lcdui.Image [Image])
    None))

; from javax.microedition.lcdui.Image import Image
(defn _ImageCompleteUtil_instance []
  (return (ImageCompleteUtil)))

(lazy_static ImageCompleteUtil "instance" _ImageCompleteUtil_instance)

