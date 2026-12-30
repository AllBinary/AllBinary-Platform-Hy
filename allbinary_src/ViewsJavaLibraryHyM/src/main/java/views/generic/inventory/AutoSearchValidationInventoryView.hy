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
; package views.generic.inventory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import views.generic.inventory.InventorySearch [InventorySearch])
(defclass [java_inherited_overloads] AutoSearchValidationInventoryView [InventorySearch]
  (defn __init__ [self #^ SearchRequest searchRequest]
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (. (super) (__init__ searchRequest))
    None)
  (defn isValid [self]
    (return True))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (return None)))

; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

