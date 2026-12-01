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
; package org.allbinary.logic.visual.dhtml.style.css.property.font
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FontFamilyData []
  (setv #^ FontFamilyData instance None)
  (defn _init_fields [self]
    (setv self.NAME "FONT_FAMILY_NAME")
    (setv self.VALUE "font-family")
    None)
  (defn [staticmethod] getInstance []
    (return FontFamilyData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _FontFamilyData_instance []
  (return (FontFamilyData)))

(lazy_static FontFamilyData "instance" _FontFamilyData_instance)

