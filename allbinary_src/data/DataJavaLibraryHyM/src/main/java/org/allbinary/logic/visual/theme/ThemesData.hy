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
(defclass ThemesData []
  (setv #^ ThemesData instance None)
  (defn _init_fields [self]
    (setv self.NAME "THEMES_NAME")
    None)
  (defn [staticmethod] getInstance []
    (return ThemesData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _ThemesData_instance []
  (return (ThemesData)))

(lazy_static ThemesData "instance" _ThemesData_instance)

