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
; package org.allbinary.graphics.form.item.validation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.control.validate.ValidatorBase [ValidatorBase])
(defclass [java_inherited_overloads] TextFieldItemValidator [ValidatorBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "textFieldItem" None))
    (. (vars self) (setdefault "min" 0))
    (. (vars self) (setdefault "max" 0))
    (. (vars self) (setdefault "allowOnEmpty" False))
    None)
  (defn _init_fields [self]
    (when (not-in "textFieldItem" (vars self))
      (setv self.textFieldItem None))
    (when (not-in "min" (vars self))
      (setv self.min 0))
    (when (not-in "max" (vars self))
      (setv self.max 0))
    (when (not-in "allowOnEmpty" (vars self))
      (setv self.allowOnEmpty False))
    None)
  (defn __init__ [self #^ ABTextFieldItem textFieldItem #^ int min #^ int max #^ bool allowOnEmpty]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.form.item.ABTextFieldItem [ABTextFieldItem])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.textFieldItem textFieldItem)
    (setv self.min min)
    (setv self.max max)
    (setv self.allowOnEmpty allowOnEmpty)
    None)
  (defn isValid [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (setv booleanFactory (BooleanFactory.getInstance))
    (setv result booleanFactory.TRUE)
    (setv string (self.textFieldItem.getString))
    (setv textLength (len string))
    (if (or (and (= textLength 0) self.allowOnEmpty) (and (> textLength self.min) (< textLength self.max)))
      None
      (cond
        (< textLength self.min)
          (setv result booleanFactory.FALSE)
        (> textLength self.max)
          (setv result booleanFactory.FALSE)))
    (return result))
  (defn toList [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (BasicArrayListD))
    (setv string (self.textFieldItem.getString))
    (setv textLength (len string))
    (if (and (> textLength self.min) (< textLength self.max))
      None
      (do
        (setv label (self.textFieldItem.getLabel))
        (setv name (java_substring label 0 (if (and (<= (setx _jw (- (len label) 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (cond
          (< textLength self.min)
            (list_.add (str (. (StringMaker) (append name) (append " is to short"))))
          (> textLength self.max)
            (list_.add (str (. (StringMaker) (append name) (append " is to long")))))))
    (return list_)))

; from org.allbinary.graphics.form.item.ABTextFieldItem import ABTextFieldItem
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

