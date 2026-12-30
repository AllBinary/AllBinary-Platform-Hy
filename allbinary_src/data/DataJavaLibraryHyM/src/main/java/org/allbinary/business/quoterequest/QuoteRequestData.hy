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
; package org.allbinary.business.quoterequest
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass QuoteRequestData []
  (setv #^ QuoteRequestData instance None)
  (defn _init_fields [self]
    (setv self.ID "QUOTEREQUEST_ID")
    (setv self.PROJECT_INFO "QUOTEREQUEST_PROJECT_INFO")
    (setv self.CUSTOMER_COMMENTS "QUOTEREQUEST_CUSTOMER_COMMENTS")
    (setv self.BUDGET "QUOTEREQUEST_BUDGET")
    (setv self.TIMEFRAME "QUOTEREQUEST_TIMEFRAME")
    (setv self.COMMENTS "QUOTEREQUEST_COMMENTS")
    None)
  (defn [staticmethod] getInstance []
    (return QuoteRequestData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _QuoteRequestData_instance []
  (return (QuoteRequestData)))

(lazy_static QuoteRequestData "instance" _QuoteRequestData_instance)

