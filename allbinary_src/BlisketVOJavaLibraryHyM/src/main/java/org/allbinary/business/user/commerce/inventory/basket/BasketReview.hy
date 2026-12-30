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
; package org.allbinary.business.user.commerce.inventory.basket
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass BasketReview []
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.items (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isValid [self]
    (return True))
  (defn addItem [self #^ Item item]
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (self.items.add item)
    None)
  (defn getItems [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.items))
  (defn removeItem [self #^ str id]
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (setv itemArray (self.items.toArray))
    (setv size (len itemArray))
    (for [index (range 0 size)]
      (setv item (get itemArray index))
      (when (= (java_compare_to (item.getId) id) 0)
        (self.items.remove item)))
    None)
  (defn adjustItem [self #^ str id #^ str num]
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (setv itemArray (self.items.toArray))
    (setv size (len itemArray))
    (for [index (range 0 size)]
      (setv item (get itemArray index))
      (when (= (java_compare_to (item.getId) id) 0)
        (item.setNumber num)))
    None)
  (defn getTotalWeight [self]
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (setv weightFloat 0.0)
    (setv itemArray (self.items.toArray))
    (setv size (len itemArray))
    (for [index (range 0 size)]
      (setv item (get itemArray index))
      (+= weightFloat (float (float (item.getWeight)))))
    (return (str (float weightFloat))))
  (defn getNumberOfItems [self]
    (return (int (self.items.size))))
  (defn getIds [self]
    (import java.util.HashSet [HashSet])
    (import java.util.Set [Set])
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (setv idSet (HashSet))
    (setv itemArray (self.items.toArray))
    (setv size (len itemArray))
    (for [index (range 0 size)]
      (setv item (get itemArray index))
      (idSet.add (item.getId)))
    (return idSet))
  (defn getNumberOf [self #^ str id]
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (setv itemArray (self.items.toArray))
    (setv size (len itemArray))
    (for [index (range 0 size)]
      (setv item (get itemArray index))
      (when (= (java_compare_to (item.getId) id) 0)
        (return (int (item.getNumber)))))
    (return (int 0)))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.commerce.inventory.basket.BasketData [BasketData])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (import org.allbinary.business.user.commerce.inventory.item.ItemView [ItemView])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement BasketData.BASKET))
    (setv itemArray (self.items.toArray))
    (setv size (len itemArray))
    (for [index (range 0 size)]
      (setv item (get itemArray index))
      (node.appendChild (. (ItemView item (BasicArrayListD)) (toXmlNode document))))
    (return node)))

; from java.util.HashSet import HashSet
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.inventory.item.Item import Item
; from org.allbinary.business.user.commerce.inventory.item.ItemView import ItemView
; from org.allbinary.logic.StdUtil import StdUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

