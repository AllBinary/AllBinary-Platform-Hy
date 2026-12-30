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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InputFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.KEY_CODE_LABEL "KeyCode: ")
    (setv self.DEVICE_ID_LABEL "DeviceId: ")
    (setv self.MAX (. (SmallIntegerSingletonFactory.getInstance) (getMin)))
    (setv self.inputIntegerArray (* [None] self.MAX))
    (setv self.NO_INPUT (Input 0 self.commonStrings.UNKNOWN))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is InputFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv InputFactory.instance (InputFactory)))
    (return InputFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    (setv size (len self.inputIntegerArray))
    (for [index (range 0 size)]
      (setv (get self.inputIntegerArray index) self.NO_INPUT))
    None)
  (defn add [self #^ int id #^ Input input]
    (setv (get self.inputIntegerArray id) input)
    None)
  (defn getInstanceById [self #^ int id]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (when (< id 0)
      (setv id (if (and (<= (setx _jw (- id)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (when (> id (len self.inputIntegerArray))
      (self.logUtil.putF (str (. (StringMaker) (append "Warning id: ") (appendint id))) self self.commonStrings.GET_INSTANCE)
      (return self.NO_INPUT))
    (return (get self.inputIntegerArray id))))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.game.input.Input [Input])
(defn _InputFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static InputFactory "instance" _InputFactory_instance)

