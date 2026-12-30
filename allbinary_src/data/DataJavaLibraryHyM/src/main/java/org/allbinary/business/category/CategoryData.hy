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
; package org.allbinary.business.category
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CategoryData []
  (setv #^ CategoryData instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.io.file.CommonDataFileStrings [CommonDataFileStrings])
    (setv self.PARENT "CATEGORY_PARENT")
    (setv self.NAME "CATEGORY_NAME")
    (setv self.PATH "CATEGORY_PATH")
    (setv self.LABEL "CATEGORY_LABEL")
    (setv self.VIEW "CATEGORY_VIEW_CATEGORY")
    (setv self.LEVEL "CATEGORY_LEVEL")
    (setv self.REQUEST "request")
    (setv self.ROOTCATEGORY "Category")
    (setv self.UNCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) UNCRYPTED_EXTENSION))
    (setv self.ENCRYPTED_EXTENSION (. (CommonDataFileStrings.getInstance) ENCRYPTED_EXTENSION))
    None)
  (defn [staticmethod] getInstance []
    (return CategoryData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from org.allbinary.logic.io.file.CommonDataFileStrings import CommonDataFileStrings
(defn _CategoryData_instance []
  (return (CategoryData)))

(lazy_static CategoryData "instance" _CategoryData_instance)

