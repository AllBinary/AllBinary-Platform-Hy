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
; package org.allbinary.logic.communication.http
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AcceptableResponseUtil []
  (setv #^ AcceptableResponseUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.candidateVector (BasicArrayListD))
    (setv self.tagNameVector (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AcceptableResponseUtil.instance))
  (defn [staticmethod] _static_init []
    (import org.allbinary.TsUtil [TsUtil])
    (. (TsUtil.getInstance) (hashCode (. (AcceptableResponseFactory.getInstance) HTML)))
    None)
  (defn get [self #^ int index]
    (return (self.candidateVector.get index)))
  (defn getTagName [self #^ int index]
    (return (self.tagNameVector.get index)))
  (defn size [self]
    (return (self.candidateVector.size))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.StdUtil import StdUtil
(import org.allbinary.logic.communication.http.AcceptableResponseFactory [AcceptableResponseFactory])
(defn _AcceptableResponseUtil_instance []
  (return (AcceptableResponseUtil)))

(lazy_static AcceptableResponseUtil "instance" _AcceptableResponseUtil_instance)
(AcceptableResponseUtil._static_init)

