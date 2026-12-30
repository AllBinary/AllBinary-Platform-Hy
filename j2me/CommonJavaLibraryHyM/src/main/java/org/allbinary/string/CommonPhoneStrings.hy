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
(defclass CommonPhoneStrings []
  (setv #^ CommonPhoneStrings instance None)
  (defn _init_fields [self]
    (setv self.UP "UP")
    (setv self.DOWN "DOWN")
    (setv self.LEFT "LEFT")
    (setv self.RIGHT "RIGHT")
    (setv self.ZERO "0")
    (setv self.ONE "1")
    (setv self.TWO "2")
    (setv self.THREE "3")
    (setv self.FOUR "4")
    (setv self.FIVE "5")
    (setv self.SIX "6")
    (setv self.SEVEN "7")
    (setv self.EIGHT "8")
    (setv self.NINE "9")
    (setv self.POUND "#")
    (setv self.STAR "*")
    (setv self.FIRE "FIRE")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CommonPhoneStrings.instance)))

; from jsinterop.annotations.JsType import JsType
(defn _CommonPhoneStrings_instance []
  (return (CommonPhoneStrings)))

(lazy_static CommonPhoneStrings "instance" _CommonPhoneStrings_instance)

