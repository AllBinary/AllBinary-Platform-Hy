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
; package org.allbinary.logic.control.validate
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.control.validate.ValidatorBaseInterface [ValidatorBaseInterface])
(defclass ValidatorBase [ValidatorBaseInterface]
  (setv #^ ValidatorBase instance None)
  (defn [staticmethod] getInstance []
    (return ValidatorBase.instance))
  (defn __init__ [self]
    None)
  (defn isValid [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (return (. (BooleanFactory.getInstance) TRUE)))
  (defn validationInfo [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn toHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE)))
  (defn toList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _ValidatorBase_instance []
  (return (ValidatorBase)))

(lazy_static ValidatorBase "instance" _ValidatorBase_instance)

