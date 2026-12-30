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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Date [Date])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.user.commerce.inventory.order.Order [Order])
(import org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface [OrderHistoryInterface])
(defclass [java_inherited_overloads] OrderHistory [#* (java_bases Order OrderHistoryInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "userName" None))
    (. (vars self) (setdefault "shippingAddress" None))
    (. (vars self) (setdefault "billingAddress" None))
    (. (vars self) (setdefault "payment" None))
    (. (vars self) (setdefault "shipDate" None))
    (. (vars self) (setdefault "orderDate" None))
    (. (vars self) (setdefault "transDate" None))
    (. (vars self) (setdefault "cancelDate" None))
    (. (vars self) (setdefault "status" None))
    (. (vars self) (setdefault "subTotal" None))
    (. (vars self) (setdefault "shippingCost" None))
    (. (vars self) (setdefault "taxes" None))
    (. (vars self) (setdefault "total" None))
    None)
  (defn _init_fields [self]
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "shippingAddress" (vars self))
      (setv self.shippingAddress None))
    (when (not-in "billingAddress" (vars self))
      (setv self.billingAddress None))
    (when (not-in "payment" (vars self))
      (setv self.payment None))
    (when (not-in "shipDate" (vars self))
      (setv self.shipDate None))
    (when (not-in "orderDate" (vars self))
      (setv self.orderDate None))
    (when (not-in "transDate" (vars self))
      (setv self.transDate None))
    (when (not-in "cancelDate" (vars self))
      (setv self.cancelDate None))
    (when (not-in "status" (vars self))
      (setv self.status None))
    (when (not-in "subTotal" (vars self))
      (setv self.subTotal None))
    (when (not-in "shippingCost" (vars self))
      (setv self.shippingCost None))
    (when (not-in "taxes" (vars self))
      (setv self.taxes None))
    (when (not-in "total" (vars self))
      (setv self.total None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "BasketInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "OrderHistory")))))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn _constructor1 [self #^ BasketInterface basketInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (. (super) (__init__ basketInterface))
    (__class__._init_fields self)
    None)
  (defn _constructor2_1 [self #^ BasketInterface basketInterface #^ OrderHistory orderHistory]
    (__class__._java_defaults self)
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (. (super) (__init__ (orderHistory.getStoreName) basketInterface (orderHistory.getId) (orderHistory.getShippingMethod) (orderHistory.getSpecial) (orderHistory.getPaymentMethod)))
    (__class__._init_fields self)
    (setv self.userName (orderHistory.getUserName))
    (setv self.shippingAddress (orderHistory.getShippingAddress))
    (setv self.billingAddress (orderHistory.getBillingAddress))
    (setv self.payment (orderHistory.getPaymentInfo))
    (setv self.shipDate (orderHistory.getShipDate))
    (setv self.orderDate (orderHistory.getOrderDate))
    (setv self.transDate (orderHistory.getTransDate))
    (setv self.cancelDate (orderHistory.getCancelDate))
    (setv self.status (orderHistory.getStatus))
    (setv self.subTotal (orderHistory.getSubTotal))
    (setv self.shippingCost (orderHistory.getShippingCost))
    (setv self.taxes (orderHistory.getTaxes))
    (setv self.total (orderHistory.getTotal))
    (java_super_call (super) "setUserComments" (orderHistory.getUserComments))
    (java_super_call (super) "setUserCancelComments" (orderHistory.getUserCancelComments))
    (java_super_call (super) "setStoreComments" (orderHistory.getStoreComments))
    (java_super_call (super) "setStoreCancelComments" (orderHistory.getStoreCancelComments))
    None)
  (defn _constructor2_2 [self #^ BasketInterface basketInterface #^ HashMap orderHistoryHashMap]
    (__class__._java_defaults self)
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.BillingAddressData [BillingAddressData])
    (import org.allbinary.business.user.address.ShippingAddressData [ShippingAddressData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (. (super) (__init__ (orderHistoryHashMap.get (. (StoreFrontData.getInstance) NAME)) basketInterface (orderHistoryHashMap.get OrderData.ID) (orderHistoryHashMap.get ShippingMethodData.NAME) (orderHistoryHashMap.get (. (EntryData.getInstance) SPECIAL)) (orderHistoryHashMap.get PaymentData.METHOD)))
    (__class__._init_fields self)
    (setv self.shippingAddress (StreetAddress (orderHistoryHashMap.get ShippingAddressData.NAME) (orderHistoryHashMap.get ShippingAddressData.STREET) (orderHistoryHashMap.get ShippingAddressData.CITY) (orderHistoryHashMap.get ShippingAddressData.STATE) (orderHistoryHashMap.get ShippingAddressData.CODE) (orderHistoryHashMap.get ShippingAddressData.COUNTRY)))
    (setv self.billingAddress (StreetAddress (orderHistoryHashMap.get BillingAddressData.NAME) (orderHistoryHashMap.get BillingAddressData.STREET) (orderHistoryHashMap.get BillingAddressData.CITY) (orderHistoryHashMap.get BillingAddressData.STATE) (orderHistoryHashMap.get BillingAddressData.CODE) (orderHistoryHashMap.get BillingAddressData.COUNTRY)))
    (setv self.payment (Payment orderHistoryHashMap))
    (setv self.userName (orderHistoryHashMap.get UserData.USERNAME))
    (setv self.orderDate (orderHistoryHashMap.get OrderHistoryData.ORDERDATE))
    (setv self.shipDate (orderHistoryHashMap.get OrderHistoryData.SHIPPEDDATE))
    (setv self.transDate (orderHistoryHashMap.get OrderHistoryData.TRANSDATE))
    (setv self.cancelDate (orderHistoryHashMap.get OrderHistoryData.CANCELDATE))
    (setv self.status (orderHistoryHashMap.get OrderHistoryData.STATUS))
    (setv self.subTotal (Money (orderHistoryHashMap.get OrderHistoryData.SUBTOTAL)))
    (setv self.total (Money (orderHistoryHashMap.get OrderHistoryData.TOTAL)))
    (setv self.shippingCost (Money (orderHistoryHashMap.get OrderHistoryData.SHIPPINGCOST)))
    (setv self.taxes (Money (orderHistoryHashMap.get OrderHistoryData.TAX)))
    (java_super_call (super) "setUserComments" (orderHistoryHashMap.get OrderData.CUSTOMERCOMMENT))
    (java_super_call (super) "setUserCancelComments" (orderHistoryHashMap.get OrderData.CUSTOMERCANCELCOMMENT))
    (java_super_call (super) "setStoreComments" (orderHistoryHashMap.get OrderData.STORECOMMENT))
    (java_super_call (super) "setStoreCancelComments" (orderHistoryHashMap.get OrderData.STORECANCELCOMMENT))
    None)
  (defn setUserName [self #^ str value]
    (setv self.userName value)
    None)
  (defn setDefaultShippingAddress [self #^ StreetAddress shippingAddress]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (setv self.shippingAddress shippingAddress)
    None)
  (defn setBillingAddress [self #^ StreetAddress billingAddress]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (setv self.billingAddress billingAddress)
    None)
  (defn setPaymentInfo [self #^ Payment payment]
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (setv self.payment payment)
    None)
  (defn setShipDate [self #^ str value]
    (setv self.shipDate value)
    None)
  (defn setOrderDate [self #^ str value]
    (setv self.orderDate value)
    None)
  (defn setTransDate [self #^ str value]
    (setv self.transDate value)
    None)
  (defn setCancelDate [self #^ str value]
    (setv self.cancelDate value)
    None)
  (defn setStatus [self #^ str value]
    (setv self.status value)
    None)
  (defn setSubTotal [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv self.subTotal value)
    None)
  (defn setShippingCost [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv self.shippingCost value)
    None)
  (defn setTaxes [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv self.taxes value)
    None)
  (defn setTotal [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv self.total value)
    None)
  (defn getUserName [self]
    (return self.userName))
  (defn getShippingAddress [self]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (return self.shippingAddress))
  (defn getBillingAddress [self]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (return self.billingAddress))
  (defn getPaymentInfo [self]
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (return self.payment))
  (defn getShipDate [self]
    (return self.shipDate))
  (defn getOrderDate [self]
    (return self.orderDate))
  (defn getTransDate [self]
    (return self.transDate))
  (defn getCancelDate [self]
    (return self.cancelDate))
  (defn getStatus [self]
    (return self.status))
  (defn getSubTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.subTotal))
  (defn getShippingCost [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.shippingCost))
  (defn getTaxes [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.taxes))
  (defn getTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.total))
  (defn toHashMap [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put UserData.USERNAME self.userName)
    (hashMap.put OrderHistoryData.ORDERDATE self.orderDate)
    (hashMap.put OrderHistoryData.SHIPPEDDATE self.shipDate)
    (hashMap.put OrderHistoryData.TRANSDATE self.transDate)
    (hashMap.put OrderHistoryData.CANCELDATE self.cancelDate)
    (hashMap.put OrderHistoryData.ORDERDATEFORMATTED (str (Date (int (int self.orderDate)))))
    (hashMap.put OrderHistoryData.SHIPPEDDATEFORMATTED (str (Date (int (int self.shipDate)))))
    (hashMap.put OrderHistoryData.TRANSDATEFORMATTED (str (Date (int (int self.transDate)))))
    (hashMap.put OrderHistoryData.CANCELDATEFORMATTED (str (Date (int (int self.cancelDate)))))
    (hashMap.put OrderHistoryData.STATUS self.status)
    (hashMap.put OrderHistoryData.SUBTOTAL (str self.subTotal))
    (hashMap.put OrderHistoryData.TOTAL (str self.total))
    (hashMap.put OrderHistoryData.SHIPPINGCOST (str self.shippingCost))
    (hashMap.put OrderHistoryData.TAX (str self.taxes))
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.business.user.address.BillingAddressData [BillingAddressData])
    (import org.allbinary.business.user.address.ShippingAddressData [ShippingAddressData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hashMap (self.toHashMap))
    (setv keySet (hashMap.keySet))
    (setv keyArray (keySet.toArray))
    (setv size (len keyArray))
    (setv node (document.createElement OrderHistoryData.ORDERHISTORY))
    (node.appendChild (java_super_call (super) "toXmlNode" document))
    (setv billingAddressNode (document.createElement BillingAddressData.BILLINGADDRESS))
    (billingAddressNode.appendChild (self.billingAddress.toXmlNode document))
    (setv shippingAddressNode (document.createElement ShippingAddressData.SHIPPINGADDRESS))
    (shippingAddressNode.appendChild (self.shippingAddress.toXmlNode document))
    (node.appendChild billingAddressNode)
    (node.appendChild shippingAddressNode)
    (node.appendChild (self.payment.toXmlNode document))
    (for [i (range 0 size)]
      (setv name (get keyArray i))
      (setv value (hashMap.get name))
      (setv value (. (StringUtil.getInstance) (getNonNull value)))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
    (return node))
  (defn getPaymentMethod [self]
    (return (java_super_call (super) "getPaymentMethod"))))

; from java.util.Date import Date
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.address.BillingAddressData import BillingAddressData
; from org.allbinary.business.user.address.ShippingAddressData import ShippingAddressData
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.business.user.commerce.money.payment.Payment import Payment
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

