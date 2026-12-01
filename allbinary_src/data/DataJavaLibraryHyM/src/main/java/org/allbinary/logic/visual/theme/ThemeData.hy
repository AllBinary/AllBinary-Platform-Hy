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
; package org.allbinary.logic.visual.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThemeData []
  (setv #^ ThemeData instance None)
  (defn _init_fields [self]
    (setv self.NAME "THEME_NAME")
    (setv self.PATH "THEME_PATH")
    (setv self.PREVIEW_IMAGE_NAME "THEME_PREVIEW_IMAGE_NAME")
    (setv self.PREVIEW_IMAGE_PATH "THEME_PREVIEW_IMAGE_PATH")
    None)
  (defn [staticmethod] getInstance []
    (return ThemeData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _ThemeData_instance []
  (return (ThemeData)))

(lazy_static ThemeData "instance" _ThemeData_instance)

