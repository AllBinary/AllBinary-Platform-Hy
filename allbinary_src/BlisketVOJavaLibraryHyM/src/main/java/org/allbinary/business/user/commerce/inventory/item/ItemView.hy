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
(defclass ItemView []
  (defn _init_fields [self]
    (when (not-in "itemInterface" (vars self))
      (setv self.itemInterface None))
    (when (not-in "vector" (vars self))
      (setv self.vector None))
    None)
  (defn __init__ [self #^ OrderItemInterface itemInterface #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.itemInterface itemInterface)
    (setv self.vector vector)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.commerce.inventory.item.ItemData [ItemData])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemView [BasicItemView])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.itemInterface.toHashMap))
    (setv keySet (hashMap.keySet))
    (setv node (document.createElement ItemData.ITEM))
    (setv basicItemView (BasicItemView self.itemInterface self.vector))
    (node.appendChild (basicItemView.toXmlNode document))
    (setv stringUtil (StringUtil.getInstance))
    (setv nameArray (keySet.toArray))
    (setv size (len nameArray))
    (for [index (range 0 size)]
      (setv name (get nameArray index))
      (setv value (hashMap.get name))
      (setv value (stringUtil.getNonNull value))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
    (setv shippingAddressNode (document.createElement StreetAddressData.NAME))
    (shippingAddressNode.appendChild (. (self.itemInterface.getShippingAddress) (toXmlNode document)))
    (return node)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.address.StreetAddressData import StreetAddressData
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

