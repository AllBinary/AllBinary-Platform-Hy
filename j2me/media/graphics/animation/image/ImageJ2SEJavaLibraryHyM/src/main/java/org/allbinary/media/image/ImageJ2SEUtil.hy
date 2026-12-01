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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageJ2SEUtil []
  (setv #^ ImageJ2SEUtil instance None)
  (defn _init_fields [self]
    (setv self.TRANSPARENT_COLOR (Color 0 0 0 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ImageJ2SEUtil.instance)))

; from java.awt.Color import Color
(defn _ImageJ2SEUtil_instance []
  (return (ImageJ2SEUtil)))

(lazy_static ImageJ2SEUtil "instance" _ImageJ2SEUtil_instance)

