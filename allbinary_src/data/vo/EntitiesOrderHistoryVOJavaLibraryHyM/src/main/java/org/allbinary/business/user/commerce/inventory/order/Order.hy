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
; package org.allbinary.business.user.commerce.inventory.order
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
; from java.io.Serializable import Serializable
(import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
(defclass Order [#* (java_bases OrderInterface object)]
  (defn _init_fields [self]
    (when (not-in "basket" (vars self))
      (setv self.basket None))
    (when (not-in "paymentMethod" (vars self))
      (setv self.paymentMethod None))
    (when (not-in "shippingType" (vars self))
      (setv self.shippingType None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "special" (vars self))
      (setv self.special None))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "userComment" (vars self))
      (setv self.userComment None))
    (when (not-in "userCancelComment" (vars self))
      (setv self.userCancelComment None))
    (when (not-in "storeComment" (vars self))
      (setv self.storeComment None))
    (when (not-in "storeCancelComment" (vars self))
      (setv self.storeCancelComment None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 6)
        (__class__._constructor6 self #* args))
    None)
  (defn _constructor1 [self #^ BasketInterface basket]
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv self.basket basket)
    (setv self.id None)
    (setv self.shippingType (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn _constructor6 [self #^ str storeName #^ BasketInterface basket #^ str id #^ str shippingType #^ str special #^ str paymentMethod]
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (__class__._init_fields self)
    (setv self.storeName storeName)
    (setv self.basket basket)
    (setv self.id id)
    (setv self.shippingType shippingType)
    (setv self.special special)
    (setv self.paymentMethod paymentMethod)
    None)
  (defn isIdValid [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (when (or (is (self.getId) None) (= (java_compare_to (self.getId) (. (StringUtil.getInstance) EMPTY_STRING)) 0) (> (len (self.getId)) OrderHistoryData.MAXIDLEN) (not (. (StringValidationUtil.getInstance) (isNumber (self.getId)))))
      (return False))
    (return True))
  (defn isValid [self]
    (return True))
  (defn getIdValidationInfo [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (when (or (is (self.getId) None) (= (java_compare_to (self.getId) EMPTY_STRING) 0) (> (len (self.getId)) OrderHistoryData.MAXIDLEN) (not (. (StringValidationUtil.getInstance) (isNumber (self.getId)))))
      (return (+ "Please enter a valid order Id < " (str OrderHistoryData.MAXIDLEN) " digits in length.<br>")))
    (return EMPTY_STRING))
  (defn setShippingMethod [self #^ str shippingType]
    (setv self.shippingType shippingType)
    None)
  (defn setPaymentMethod [self #^ str value]
    (setv self.paymentMethod value)
    None)
  (defn setSpecial [self #^ str special]
    (setv self.special special)
    None)
  (defn setId [self #^ str value]
    (setv self.id value)
    None)
  (defn setStoreName [self #^ str value]
    (setv self.storeName value)
    None)
  (defn setUserComments [self #^ str value]
    (setv self.userComment value)
    None)
  (defn setUserCancelComments [self #^ str value]
    (setv self.userCancelComment value)
    None)
  (defn setStoreComments [self #^ str value]
    (setv self.storeComment value)
    None)
  (defn setStoreCancelComments [self #^ str value]
    (setv self.storeCancelComment value)
    None)
  (defn getBasket [self]
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (return self.basket))
  (defn getShippingMethod [self]
    (return self.shippingType))
  (defn getPaymentMethod [self]
    (return self.paymentMethod))
  (defn getSpecial [self]
    (return self.special))
  (defn getId [self]
    (return self.id))
  (defn getStoreName [self]
    (return self.storeName))
  (defn getUserComments [self]
    (return self.userComment))
  (defn getUserCancelComments [self]
    (return self.userCancelComment))
  (defn getStoreComments [self]
    (return self.storeComment))
  (defn getStoreCancelComments [self]
    (return self.storeCancelComment))
  (defn reviewOrder [self #^ str paymentMethod]
    (return "Create your own Order.reviewOrder"))
  (defn viewOrder [self #^ str paymentMethod]
    (return "Create your own Order.viewOrder"))
  (defn emailOrder [self #^ str userName #^ str paymentMethod #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (return "Create your own Order.emailOrder"))
  (defn toHashMapOrder [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put PaymentData.METHOD self.paymentMethod)
    (hashMap.put ShippingMethodData.NAME self.shippingType)
    (hashMap.put (. (StoreFrontData.getInstance) NAME) self.storeName)
    (hashMap.put (. (EntryData.getInstance) SPECIAL) self.special)
    (hashMap.put OrderData.ID self.id)
    (hashMap.put OrderData.CUSTOMERCOMMENT self.userComment)
    (hashMap.put OrderData.CUSTOMERCANCELCOMMENT self.userCancelComment)
    (hashMap.put OrderData.STORECOMMENT self.storeComment)
    (hashMap.put OrderData.STORECANCELCOMMENT self.storeCancelComment)
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.toHashMapOrder))
    (setv keySet (hashMap.keySet))
    (setv keyArray (keySet.toArray))
    (setv size (len keyArray))
    (setv node (document.createElement OrderData.ORDER))
    (for [i (range 0 size)]
      (setv name (get keyArray i))
      (setv value (hashMap.get name))
      (setv value (. (StringUtil.getInstance) (getNonNull value)))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
    (return node)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

