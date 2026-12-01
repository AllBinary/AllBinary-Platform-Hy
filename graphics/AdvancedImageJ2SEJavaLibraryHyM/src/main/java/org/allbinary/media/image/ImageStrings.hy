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
(defclass ImageStrings []
  (setv #^ ImageStrings instance None)
  (defn _init_fields [self]
    (setv self.PNG "PNG")
    (setv self.PNG_EXTENSION ".png")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ImageStrings.instance)))

(defn _ImageStrings_instance []
  (return (ImageStrings)))

(lazy_static ImageStrings "instance" _ImageStrings_instance)

