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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass BasicItemView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "itemInterface" (vars self))
      (setv self.itemInterface None))
    (when (not-in "vector" (vars self))
      (setv self.vector None))
    None)
  (defn __init__ [self #^ ItemInterface itemInterface #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.itemInterface itemInterface)
    (setv self.vector vector)
    None)
  (defn toXmlNode [self #^ Document document]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF self.commonStrings.START self "toXmlNode"))
    (setv hashMap (self.itemInterface.toHashMap))
    (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (hashMap.put self.basicItemData.IMAGE EMPTY_STRING)
    (setv stringUtil (StringUtil.getInstance))
    (setv keySet (hashMap.keySet))
    (setv node (document.createElement self.basicItemData.ITEM))
    (setv nameArray (keySet.toArray))
    (setv size2 (len nameArray))
    (for [index (range 0 size2)]
      (setv name (get nameArray index))
      (setv value (hashMap.get name))
      (setv value (stringUtil.getNonNull value))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
    (setv totalNode ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document self.basicItemData.TOTAL (str (self.itemInterface.getTotal))))
    (node.appendChild totalNode)
    (setv size (self.vector.size))
    (for [index (range 0 size)]
      (setv domNodeInterface (self.vector.get index))
      (setv customNode (domNodeInterface.toXmlNode document))
      (node.appendChild customNode))
    (return node))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn view [self]
    (return None)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])

