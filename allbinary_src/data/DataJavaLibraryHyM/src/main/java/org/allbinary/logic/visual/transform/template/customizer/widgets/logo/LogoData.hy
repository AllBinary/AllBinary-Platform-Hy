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
; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LogoData []
  (setv #^ LogoData instance None)
  (defn _init_fields [self]
    (setv self.NAME "LOGO_NAME")
    (setv self.IMAGEPATH "LOGO_IMAGE_PATH")
    (setv self.IMAGEFILENAME "LOGO_IMAGE_FILE_NAME")
    (setv self.IMAGE "LOGO_IMAGE")
    None)
  (defn [staticmethod] getInstance []
    (return LogoData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _LogoData_instance []
  (return (LogoData)))

(lazy_static LogoData "instance" _LogoData_instance)

