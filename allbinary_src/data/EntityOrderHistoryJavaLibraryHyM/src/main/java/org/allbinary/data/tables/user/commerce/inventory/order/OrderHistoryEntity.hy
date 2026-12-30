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
; package org.allbinary.data.tables.user.commerce.inventory.order
(import __future__ [annotations])
(import random)
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface [OrderHistoryEntityInterface])
(defclass [java_inherited_overloads] OrderHistoryEntity [#* (java_bases AbSqlBean OrderHistoryEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "orderhistory")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.HistoryDbInitInfo [HistoryDbInitInfo])
    (. (super) (__init__ (HistoryDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
    None)
  (defn insert_j2 [self #^ str userName #^ Order order]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (import org.allbinary.business.user.commerce.inventory.order.Order [Order])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (import org.allbinary.business.user.commerce.money.tax.TaxFactory [TaxFactory])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethods [ShippingMethods])
    (import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface [ShippingInterface])
    (import org.allbinary.data.generator.OrderHistoryIdGenerator [OrderHistoryIdGenerator])
    (import org.allbinary.data.tables.TableDataFactory [TableDataFactory])
    (import org.allbinary.data.tables.user.address.billing.BillingAddressesEntity [BillingAddressesEntity])
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity [ShippingAddressesEntity])
    (import org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity [PaymentEntity])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv vector (BasicArrayListD))
    (try
      (setv paymentInterface (. (PaymentEntity) (getDefault userName)))
      (setv billingAddress (. (BillingAddressesEntity userName) (getDefault)))
      (setv shippingAddress (. (ShippingAddressesEntity userName) (getDefault)))
      (setv abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (order.getStoreName)))
      (setv shippingInterface (. (ShippingMethods abeClientInformation storeFrontInterface) (getShippingInterface (order.getShippingMethod))))
      (setv shippingCost (shippingInterface.getCost order))
      (setv basketInterface (order.getBasket))
      (setv subTotal (basketInterface.getSubTotal))
      (setv taxRate (. (TaxFactory.getInstance) (getInstance abeClientInformation storeFrontInterface) (getTaxRate shippingAddress storeFrontInterface)))
      (setv tax (Money))
      (setv total (Money))
      ((if (= (. (type total) __name__) "Money") (getattr total "add_j1_2" total.add) total.add) (str shippingCost))
      ((if (= (. (type total) __name__) "Money") (getattr total "add_j1_2" total.add) total.add) (str subTotal))
      ((if (= (. (type tax) __name__) "Money") (getattr tax "add_j1_2" tax.add) tax.add) (str total))
      ((if (= (. (type tax) __name__) "Money") (getattr tax "multiply_j1_1" tax.multiply) tax.multiply) taxRate)
      ((if (= (. (type total) __name__) "Money") (getattr total "add_j1_2" total.add) total.add) (str tax))
      (setv empty (. (StringUtil.getInstance) EMPTY_STRING))
      (vector.add (. (OrderHistoryIdGenerator) (getNext)))
      (setv ZERO (. (TableDataFactory.getInstance) ZERO_STRING))
      (vector.add (order.getId))
      (vector.add userName)
      (vector.add (order.getStoreName))
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (vector.add ZERO)
      (vector.add time)
      (vector.add ZERO)
      (vector.add ZERO)
      (vector.add OrderHistoryData.PREPROCESSING)
      (vector.add (order.getPaymentMethod))
      (if (is-not paymentInterface None)
        (do
          (vector.add (paymentInterface.getName))
          (vector.add (paymentInterface.getType))
          (vector.add (paymentInterface.getExpiration))
          (setv random (. (random.Random) (randrange SuperCrypt.KEYMAX)))
          (vector.add (. (SuperCrypt random) (encrypt (paymentInterface.getNumber))))
          (vector.add (str (int random))))
        (do
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add ZERO)))
      (if (is-not billingAddress None)
        (do
          (vector.add (billingAddress.getName))
          (vector.add (billingAddress.getStreet))
          (vector.add (billingAddress.getCity))
          (vector.add (billingAddress.getState))
          (vector.add (billingAddress.getCode))
          (vector.add (billingAddress.getCountry)))
        (do
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)))
      (if (is-not shippingAddress None)
        (do
          (vector.add (shippingAddress.getName))
          (vector.add (shippingAddress.getStreet))
          (vector.add (shippingAddress.getCity))
          (vector.add (shippingAddress.getState))
          (vector.add (shippingAddress.getCode))
          (vector.add (shippingAddress.getCountry)))
        (do
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)
          (vector.add empty)))
      (vector.add (order.getShippingMethod))
      (vector.add (str subTotal))
      (vector.add (str shippingCost))
      (vector.add (str tax))
      (vector.add (str total))
      (vector.add (order.getSpecial))
      (vector.add (order.getUserComments))
      (vector.add (order.getUserCancelComments))
      (vector.add (order.getStoreComments))
      (vector.add (order.getStoreCancelComments))
      (self.insert vector)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.INSERT))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put (+ "Command Failed: " (java_str vector)) self self.INSERT e))))
    None)
  (defn insert_j1 [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "insert" values)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.INSERT))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.INSERT e))))
    None)
  (defn insert [self #* args]
    (setv implementation (__class__.__dict__.get (+ "insert_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (insert #* args))))
  (defn setStatus [self #^ str orderId #^ str status]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (setv updateHashMap (. (StdUtil.getInstance) (createHashMap)))
      (updateHashMap.put OrderHistoryData.STATUS status)
      (cond
        (= (java_compare_to status OrderHistoryData.CANCELLED) 0)
          (updateHashMap.put OrderHistoryData.CANCELDATE time)
        (= (java_compare_to status OrderHistoryData.SHIPPED) 0)
          (updateHashMap.put OrderHistoryData.SHIPPEDDATE time))
      (java_super_call (super) "updateWhere" OrderData.ID orderId updateHashMap)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "setStatus" e))))
    None)
  (defn setPaymentMethod [self #^ str orderId #^ str paymentMethod]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (setv updateHashMap (. (StdUtil.getInstance) (createHashMap)))
      (updateHashMap.put PaymentData.METHOD paymentMethod)
      (updateHashMap.put OrderHistoryData.TRANSDATE time)
      (java_super_call (super) "updateWhere" OrderData.ID orderId updateHashMap)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "setPaymentMethod" e))))
    None)
  (defn getStoreOrders [self #^ StoreFrontInterface storeFrontInterface]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.basket.Basket [Basket])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv orderReviewVector (BasicArrayListD))
    (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
    (whereHashMap.put (. (StoreFrontData.getInstance) NAME) (storeFrontInterface.getName))
    (setv orderHashMapVector (java_super_call (super) "getRows" whereHashMap))
    (setv size (orderHashMapVector.size))
    (for [i (range 0 size)]
      (setv orderReviewHashMap (orderHashMapVector.get i))
      (setv orderReview (OrderHistory (Basket) orderReviewHashMap))
      (orderReviewVector.add orderReview))
    (return orderReviewVector))
  (defn getOrders_j1 [self #^ str userName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.commerce.inventory.basket.Basket [Basket])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv orderReviewVector (BasicArrayListD))
    (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
    (whereHashMap.put UserData.USERNAME userName)
    (setv orderHashMapVector (java_super_call (super) "getRows" whereHashMap))
    (setv size (orderHashMapVector.size))
    (for [index (range 0 size)]
      (setv orderReviewHashMap (orderHashMapVector.get index))
      (setv orderReview (OrderHistory (Basket) orderReviewHashMap))
      (orderReviewVector.add orderReview))
    (return orderReviewVector))
  (defn getOrders_j3 [self #^ str status #^ str fromDate #^ str toDate]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.basket.Basket [Basket])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv orderReviewVector (BasicArrayListD))
    (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
    (whereHashMap.put OrderHistoryData.STATUS status)
    (setv orderHashMapVector (java_super_call (super) "getRowsWhereBetween" whereHashMap OrderHistoryData.ORDERDATE fromDate toDate))
    (setv size (orderHashMapVector.size))
    (for [index (range 0 size)]
      (setv orderReviewHashMap (orderHashMapVector.get index))
      (setv orderReview (OrderHistory (Basket) orderReviewHashMap))
      (orderReviewVector.add orderReview))
    (return orderReviewVector))
  (defn getOrders_j2 [self #^ str fromDate #^ str toDate]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.basket.Basket [Basket])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (setv orderReviewVector (BasicArrayListD))
    (setv orderHashMapVector (java_super_call (super) "getRowsWhereBetween" OrderHistoryData.ORDERDATE fromDate toDate))
    (setv size (orderHashMapVector.size))
    (for [index (range 0 size)]
      (setv orderReviewHashMap (orderHashMapVector.get index))
      (setv orderReview (OrderHistory (Basket) orderReviewHashMap))
      (orderReviewVector.add orderReview))
    (return orderReviewVector))
  (defn getOrders [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getOrders_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getOrders #* args))))
  (defn getOrder [self #^ str id]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.inventory.basket.Basket [Basket])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
    (whereHashMap.put OrderData.ID id)
    (setv orderReviewHashMap (java_super_call (super) "getRow" whereHashMap))
    (if (is-not orderReviewHashMap None)
      (do
        (setv orderHistory (OrderHistory (Basket) orderReviewHashMap))
        (return orderHistory))
      (return None))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.BillingAddressData [BillingAddressData])
    (import org.allbinary.business.user.address.ShippingAddressData [ShippingAddressData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv entryData (EntryData.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "CREATE TABLE ")
    (stringBuffer.append self.tableName)
    (stringBuffer.append " (")
    (stringBuffer.append entryData.ID)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append OrderData.ID)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append UserData.USERNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (StoreFrontData.getInstance) NAME))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.SHIPPEDDATE)
    (stringBuffer.append " BIGINT(19) UNSIGNED ,")
    (stringBuffer.append OrderHistoryData.ORDERDATE)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append OrderHistoryData.TRANSDATE)
    (stringBuffer.append " BIGINT(19) UNSIGNED ,")
    (stringBuffer.append OrderHistoryData.CANCELDATE)
    (stringBuffer.append " BIGINT(19) UNSIGNED ,")
    (stringBuffer.append OrderHistoryData.STATUS)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append PaymentData.METHOD)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append PaymentData.NAME)
    (stringBuffer.append " VARCHAR(255) ,")
    (stringBuffer.append PaymentData.TYPE)
    (stringBuffer.append " VARCHAR(255) ,")
    (stringBuffer.append PaymentData.EXPIRATION)
    (stringBuffer.append " VARCHAR(255) ,")
    (stringBuffer.append PaymentData.NUMBER)
    (stringBuffer.append " VARCHAR(255) ,")
    (stringBuffer.append entryData.ENCRYPTION)
    (stringBuffer.append " BIGINT(19) UNSIGNED ,")
    (stringBuffer.append BillingAddressData.NAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append BillingAddressData.STREET)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append BillingAddressData.CITY)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append BillingAddressData.STATE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append BillingAddressData.CODE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append BillingAddressData.COUNTRY)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append ShippingAddressData.NAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append ShippingAddressData.STREET)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append ShippingAddressData.CITY)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append ShippingAddressData.STATE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append ShippingAddressData.CODE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append ShippingAddressData.COUNTRY)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append ShippingMethodData.NAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.SUBTOTAL)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.SHIPPINGCOST)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.TAX)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.TOTAL)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append entryData.SPECIAL)
    (stringBuffer.append " VARCHAR(255) ,")
    (stringBuffer.append OrderData.CUSTOMERCOMMENT)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append OrderData.CUSTOMERCANCELCOMMENT)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append OrderData.STORECOMMENT)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append OrderData.STORECANCELCOMMENT)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append "PRIMARY KEY(")
    (stringBuffer.append entryData.ID)
    (stringBuffer.append ") )")
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable")))
  (defn update [self #^ HashMap whereHashMap #^ HashMap orderHashMap]
    (import java.util.HashMap [HashMap])
    (try
      (self.updateWhere whereHashMap orderHashMap)
      (except [e Exception]
        (raise e)))
    None))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from java.util.Random import Random
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.HistoryDbInitInfo import HistoryDbInitInfo
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.address.BillingAddressData import BillingAddressData
; from org.allbinary.business.user.address.ShippingAddressData import ShippingAddressData
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.inventory.basket.Basket import Basket
; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface
; from org.allbinary.business.user.commerce.inventory.order.Order import Order
; from org.allbinary.business.user.commerce.inventory.order.OrderData import OrderData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.business.user.commerce.money.payment.PaymentInterface import PaymentInterface
; from org.allbinary.business.user.commerce.money.tax.TaxFactory import TaxFactory
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.business.user.commerce.shipping.ShippingMethods import ShippingMethods
; from org.allbinary.business.user.commerce.shipping.modules.ShippingInterface import ShippingInterface
; from org.allbinary.data.generator.OrderHistoryIdGenerator import OrderHistoryIdGenerator
; from org.allbinary.data.tables.TableDataFactory import TableDataFactory
; from org.allbinary.data.tables.user.address.billing.BillingAddressesEntity import BillingAddressesEntity
; from org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity import ShippingAddressesEntity
; from org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity import PaymentEntity
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.SuperCrypt import SuperCrypt
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

