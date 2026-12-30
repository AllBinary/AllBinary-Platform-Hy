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
; package views.generic.basket
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] BasketView [#* (java_bases HttpStoreComponentView DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "request" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "request" (vars self))
      (setv self.request None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.request (. (self.getPageContext) (getRequest)))
    None)
  (defn toXmlNode [self #^ Document document]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketData [BasketData])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemView [BasicItemView])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv inventoryEntity (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
      (setv basketInterface (. (self.getWeblisketSession) (getOrder) (getBasket)))
      (setv basketNode (document.createElement BasketData.BASKET))
      (setv itemsAndNumberInBasket (basketInterface.getItems))
      (setv numberOfResults 1)
      (setv items (itemsAndNumberInBasket.keySet))
      (setv productArray (items.toArray))
      (setv size (len productArray))
      (for [index (range 0 size)]
        (setv product (java_new_string (get productArray index)))
        (setv itemInterface (inventoryEntity.getItem product))
        (if (is-not itemInterface None)
          (do
            (setv basicItemView (BasicItemView itemInterface (BasicArrayListD)))
            (setv node (basicItemView.toXmlNode document))
            (setv numberInBasket (str (basketInterface.getNumberOf product)))
            (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document BasketData.ITEMTOTALINBASKET numberInBasket))
            (setv itemPrice (itemInterface.getPrice))
            (setv itemTotal (Money itemPrice))
            ((if (= (. (type itemTotal) __name__) "Money") (getattr itemTotal "multiply_j1_2" itemTotal.multiply) itemTotal.multiply) (int (basketInterface.getNumberOf product)))
            (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document BasketData.ITEMTOTAL (str itemTotal)))
            (basketNode.appendChild node))
          (self.logUtil.putF (+ "Product Failed: " (if (is-not product None) product "null")) self "toXmlNode"))
        (setv numberOfResults (if (!= numberOfResults 2147483647) (+ numberOfResults 1) (- 2147483648))))
      (setv totalNumberNode (document.createElement SearchData.TOTAL_NUMBER_ITEMS))
      (setv totalNumberTextNode (document.createTextNode (str (basketInterface.getNumberOfItems))))
      (totalNumberNode.appendChild totalNumberTextNode)
      (setv totalWeightNode (document.createElement BasketData.TOTALWEIGHT))
      (setv totalWeightTextNode (document.createTextNode (basketInterface.getTotalWeight)))
      (totalWeightNode.appendChild totalWeightTextNode)
      (setv subTotalNode (document.createElement BasketData.SUBTOTAL))
      (setv subTotalTextNode (document.createTextNode (str (basketInterface.getSubTotal))))
      (subTotalNode.appendChild subTotalTextNode)
      (basketNode.appendChild totalNumberNode)
      (basketNode.appendChild totalWeightNode)
      (basketNode.appendChild subTotalNode)
      (return basketNode)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "toXmlNode" e))
        (raise e)))
    None)
  (defn addDomNodeInterfaces [self]
    (self.addDomNodeInterface self)
    None)
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.addDomNodeInterfaces)
      (return (java_super_call (super) "view"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.commerce.inventory.basket.BasketData import BasketData
; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface
; from org.allbinary.business.user.commerce.inventory.item.BasicItemView import BasicItemView
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchData import SearchData
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

