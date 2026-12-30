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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformInfoData []
  (setv #^ TransformInfoData instance None)
  (defn _init_fields [self]
    (setv self.PARENT "TRANSFORM_INFO_PARENT")
    (setv self.MAPPED "TRANSFORM_INFO_MAPPED")
    (setv self.NAME "TRANSFORM_INFO_NAME")
    (setv self.DESCRIPTION "TRANSFORM_INFO_DESCRIPTION")
    (setv self.CATEGORY "TRANSFORM_INFO_CATEGORY")
    (setv self.OBJECTFILENAME "TRANSFORM_INFO_OBJECTFILENAME")
    (setv self.OBJECT "TRANSFORM_INFO_OBJECT")
    (setv self.OBJECTCONFIGFILENAME "TRANSFORM_INFO_OBJECTCONFIGFILENAME")
    (setv self.OBJECTCONFIG "TRANSFORM_INFO_OBJECTCONFIG")
    (setv self.TEMPLATEFILENAME "TRANSFORM_INFO_TEMPLATEFILENAME")
    (setv self.TEMPLATE "TRANSFORM_INFO_TEMPLATE")
    (setv self.DATAFILENAME "TRANSFORM_INFO_DATAFILENAME")
    (setv self.DATA "TRANSFORM_INFO_DATA")
    (setv self.LABEL "TRANSFORM_INFO_LABEL")
    (setv self.OWNER (+ "OWNER_" (if (is-not self.NAME None) self.NAME "null")))
    (setv self.PARTIAL (+ "PARTIAL_" (if (is-not self.NAME None) self.NAME "null")))
    None)
  (defn [staticmethod] getInstance []
    (return TransformInfoData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _TransformInfoData_instance []
  (return (TransformInfoData)))

(lazy_static TransformInfoData "instance" _TransformInfoData_instance)

