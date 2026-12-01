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
(import org.allbinary.logic.control.validate.ValidatorBase [ValidatorBase])
(defclass [java_inherited_overloads] NumberTextFieldItemValidator [ValidatorBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "textFieldItem" None))
    (. (vars self) (setdefault "min" 0))
    (. (vars self) (setdefault "max" 0))
    (. (vars self) (setdefault "maxChars" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "textFieldItem" (vars self))
      (setv self.textFieldItem None))
    (when (not-in "min" (vars self))
      (setv self.min 0))
    (when (not-in "max" (vars self))
      (setv self.max 0))
    (when (not-in "maxChars" (vars self))
      (setv self.maxChars 0))
    None)
  (defn __init__ [self textFieldItem maxChars min max]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.form.item.ABTextFieldItem [ABTextFieldItem])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.textFieldItem textFieldItem)
    (setv self.min min)
    (setv self.max max)
    (setv self.maxChars maxChars)
    None)
  (defn isNumberValid [self value]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (return (. (BooleanFactory.getInstance) TRUE)))
  (defn toNumberVector [self value]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (return (BasicArrayListD)))
  (defn isValid [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (setv result (. (BooleanFactory.getInstance) TRUE))
    (setv string (self.textFieldItem.getString))
    (setv textLength (len string))
    (if (and (> textLength 0) (< textLength self.maxChars))
      (try
        (int (self.textFieldItem.getString))
        (except [e ValueError]
          (setv result (. (BooleanFactory.getInstance) FALSE))))
      (cond
        (< textLength 1)
          (setv result (. (BooleanFactory.getInstance) FALSE))
        (> textLength self.maxChars)
          (setv result (. (BooleanFactory.getInstance) FALSE))))
    (return result))
  (defn toList [self]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (BasicArrayListD))
    (setv string (self.textFieldItem.getString))
    (setv textLength (len string))
    (setv label (self.textFieldItem.getLabel))
    (setv name (cut label 0 (- (len label) 2) None))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv stringMaker (StringMaker))
    (if (and (> textLength 0) (< textLength self.maxChars))
      (try
        (setv number (smallIntegerSingletonFactory.createInstance (int (self.textFieldItem.getString))))
        (cond
          (> (int number) self.min)
            (do
              (stringMaker.delete 0 (stringMaker.length))
              (list_.add (str (. (stringMaker.append name) (append " is to small")))))
          (> (int number) self.max)
            (do
              (stringMaker.delete 0 (stringMaker.length))
              (list_.add (str (. (stringMaker.append name) (append " is to large"))))))
        (except [e ValueError]
          (stringMaker.delete 0 (stringMaker.length))
          (list_.add (str (. (stringMaker.append name) (append " is not a number"))))))
      (cond
        (< textLength 1)
          (do
            (stringMaker.delete 0 (stringMaker.length))
            (list_.add (str (. (stringMaker.append name) (append " is to short")))))
        (> textLength self.maxChars)
          (do
            (stringMaker.delete 0 (stringMaker.length))
            (list_.add (str (. (stringMaker.append name) (append " is to long")))))))
    (return list_)))

; from org.allbinary.graphics.form.item.ABTextFieldItem import ABTextFieldItem
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

