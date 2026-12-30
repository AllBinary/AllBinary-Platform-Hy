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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FormTypeFactory []
  (setv #^ FormTypeFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.UNK "Unknown FormType")
    (setv self.NULL_FORM_TYPE (FormType (. (StringUtil.getInstance) NULL_STRING)))
    (setv self.TEMP_HORIZONTAL_FORM (FormType "TempHorizontal"))
    (setv self.HORIZONTAL_FORM (FormType "Horizontal"))
    (setv self.VERTICAL_CENTER_FORM (FormType "Vertical"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FormTypeFactory.instance))
  (defn getFormType [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv formType None)
    (if (java_predicate displayInfo "isPortrait")
      (setv formType self.VERTICAL_CENTER_FORM)
      (setv formType self.HORIZONTAL_FORM))
    (return formType)))

; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.graphics.form.FormType [FormType])
(defn _FormTypeFactory_instance []
  (return (FormTypeFactory)))

(lazy_static FormTypeFactory "instance" _FormTypeFactory_instance)

