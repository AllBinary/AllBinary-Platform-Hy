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
; package org.allbinary.business.user.commerce.inventory.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicItemData []
  (setv #^ BasicItemData instance None)
  (defn _init_fields [self]
    (setv self.ITEM "BASICITEM")
    (setv self.TOTAL "BASICITEM_TOTAL")
    (setv self.ID "BASICITEM_ID")
    (setv self.NUMBER "BASICITEM_NUMBER")
    (setv self.INBASKETS "BASICITEM_IN_BASKETS")
    (setv self.WEIGHT "BASICITEM_WEIGHT")
    (setv self.NEWORUSED "BASICITEM_NEW_OR_USED")
    (setv self.SUMMARY "BASICITEM_SUMMARY")
    (setv self.DISTRIBUTOR "BASICITEM_DISTRIBUTOR")
    (setv self.IDUSEDBYDISTRIBUTOR "BASICITEM_IDUSEDBYDISTRIBUTOR")
    (setv self.PRODUCEDBY "BASICITEM_PRODUCEDBY")
    (setv self.PRODUCTIONDATE "BASICITEM_PRODUCTIONDATE")
    (setv self.STARTPRODUCTIONDATE "BASICITEM_STARTPRODUCTIONDATE")
    (setv self.DESCRIPTION "BASICITEM_DESCRIPTION")
    (setv self.KEYWORDS "BASICITEM_KEYWORDS")
    (setv self.CATEGORY "BASICITEM_CATEGORY")
    (setv self.TYPE "BASICITEM_TYPE")
    (setv self.IMAGE "BASICITEM_IMG")
    (setv self.SMALLIMAGE "BASICITEM_SMALL_IMG")
    (setv self.MEDIUMIMAGE "BASICITEM_MEDIUM_IMG")
    (setv self.LARGEIMAGE "BASICITEM_LARGE_IMG")
    (setv self.PRICE "BASICITEM_PRICE")
    (setv self.COMMENT "BASICITEM_COMMENT")
    (setv self.CUSTOMS "BASICITEM_CUSTOMS")
    (setv self.DOWNLOADS "BASICITEM_DOWNLOADS")
    (setv self.GROUPS "BASICITEM_GROUPS")
    (setv self.OPTIONS "BASICITEM_OPTIONS")
    (setv self.PERMISSIONS "BASICITEM_PERMISSIONS")
    (setv self.SPECIALS "BASICITEM_SPECIALS")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicItemData.instance)))

(defn _BasicItemData_instance []
  (return (BasicItemData)))

(lazy_static BasicItemData "instance" _BasicItemData_instance)

