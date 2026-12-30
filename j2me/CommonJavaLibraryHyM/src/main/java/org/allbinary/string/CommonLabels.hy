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
; package org.allbinary.string
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CommonLabels []
  (setv #^ CommonLabels instance None)
  (defn _init_fields [self]
    (setv self.WIDTH_LABEL " Width: ")
    (setv self.HEIGHT_LABEL " Height: ")
    (setv self.END_LABEL "End: ")
    (setv self.TOTAL_LABEL "Total: ")
    (setv self.INDEX_LABEL "index: ")
    (setv self.START_LABEL "Start: ")
    (setv self.COMMAND_LABEL "Command: ")
    (setv self.NAME_LABEL "Name: ")
    (setv self.START self.START_LABEL)
    (setv self.ELAPSED " Elapsed: ")
    (setv self.CURRENT " Current: ")
    (setv self.NEXT "Next")
    (setv self.ITEM_LABEL "Item: ")
    (setv self.RESULT_ "Result: ")
    (setv self.COLON_SEP ": ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return CommonLabels.instance)))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty
(defn _CommonLabels_instance []
  (return (CommonLabels)))

(lazy_static CommonLabels "instance" _CommonLabels_instance)

