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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityInterface [OrderItemsEntityInterface])
(defclass [java_inherited_overloads] OrderItemsEntity [#* (java_bases AbSqlBean OrderItemsEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "tableName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (setv self.tableName "orderitems")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.HistoryDbInitInfo [HistoryDbInitInfo])
    (. (super) (__init__ (HistoryDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
    None)
  (defn insert_j2 [self #^ str userName #^ OrderInterface order]
    (import java.util.Set [Set])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.data.generator.OrderItemIdGenerator [OrderItemIdGenerator])
    (import org.allbinary.data.tables.TableDataFactory [TableDataFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv vector (BasicArrayListD))
    (try
      (setv basket (order.getBasket))
      (setv items (basket.getIds))
      (setv ZERO_STRING (. (TableDataFactory.getInstance) ZERO_STRING))
      (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
      (setv inventoryEntity (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
      (setv itemsArray (items.toArray))
      (setv itemsSize (len itemsArray))
      (for [i (range 0 itemsSize)]
        (setv item (get itemsArray i))
        (setv itemInterface (inventoryEntity.getItem item))
        (setv vector (BasicArrayListD))
        (vector.add (. (OrderItemIdGenerator) (getNext)))
        (vector.add (order.getId))
        (vector.add (. (TableDataFactory.getInstance) INTEGER_MAX_VALUE_STRING))
        (vector.add userName)
        (vector.add (order.getStoreName))
        (vector.add (itemInterface.getId))
        (vector.add (str (basket.getNumberOf item)))
        (vector.add (itemInterface.getNewOrUsed))
        (vector.add (itemInterface.getSummary))
        (vector.add (itemInterface.getDistributor))
        (vector.add (itemInterface.getIdUsedByDistributor))
        (vector.add (itemInterface.getProducedBy))
        (vector.add (itemInterface.getProductionDate))
        (vector.add (itemInterface.getStartProductionDate))
        (vector.add (itemInterface.getDescription))
        (vector.add (itemInterface.getKeywords))
        (vector.add (itemInterface.getCategory))
        (vector.add (itemInterface.getType))
        (vector.add (itemInterface.getSmallImage))
        (vector.add (itemInterface.getMediumImage))
        (vector.add (itemInterface.getLargeImage))
        (vector.add (itemInterface.getWeight))
        (vector.add (str (itemInterface.getPrice)))
        (vector.add (itemInterface.getComment))
        (vector.add (itemInterface.getCustoms))
        (vector.add (itemInterface.getDownloads))
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add EMPTY_STRING)
        (vector.add ZERO_STRING)
        (vector.add ZERO_STRING)
        (vector.add ZERO_STRING)
        (vector.add ZERO_STRING)
        (self.insert vector))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF (+ "Command Success Added: " (str (items.size))) self self.INSERT))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put (+ "Command Failed: " (if (is-not (setx _js (str vector)) None) _js "null")) self self.INSERT e))))
    None)
  (defn setStatus [self #^ str orderId #^ str groupId #^ str status]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv updateHashMap (. (StdUtil.getInstance) (createHashMap)))
      (whereHashMap.put OrderData.ID orderId)
      (whereHashMap.put ShippingMethodData.GROUP groupId)
      (updateHashMap.put OrderHistoryData.STATUS status)
      (java_super_call (super) "updateWhere" whereHashMap updateHashMap)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "setStatus" e))))
    None)
  (defn isEverythingShipped [self #^ str orderId]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv itemStatusVector (java_super_call (super) "getColumnWhere" OrderHistoryData.STATUS OrderData.ID orderId))
      (setv size (itemStatusVector.size))
      (for [index (range 0 size)]
        (setv status (itemStatusVector.get index))
        (when (!= (java_compare_to status OrderHistoryData.SHIPPED) 0)
          (return False)))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "isEverythingShipped" e))
        (return False)))
    None)
  (defn getBasketReview [self #^ str orderId]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketReview [BasketReview])
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv basketReview (BasketReview))
      (setv keyValues (. (StdUtil.getInstance) (createHashMap)))
      (keyValues.put OrderData.ID orderId)
      (setv items (java_super_call (super) "getRows" keyValues))
      (setv entryData (EntryData.getInstance))
      (if (and (is-not items None) (> (items.size) 0))
        (do
          (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
          (setv itemsArray (items.toArray))
          (setv itemsSize (len itemsArray))
          (for [i (range 0 itemsSize)]
            (setv itemHashMap (get itemsArray i))
            (itemHashMap.put self.basicItemData.INBASKETS EMPTY_STRING)
            (itemHashMap.put entryData.ENABLE EMPTY_STRING)
            (itemHashMap.put entryData.TIMECREATED EMPTY_STRING)
            (itemHashMap.put entryData.LASTMODIFIED EMPTY_STRING)
            (itemHashMap.put self.basicItemData.GROUPS EMPTY_STRING)
            (itemHashMap.put self.basicItemData.OPTIONS EMPTY_STRING)
            (itemHashMap.put self.basicItemData.PERMISSIONS EMPTY_STRING)
            (itemHashMap.put self.basicItemData.SPECIALS EMPTY_STRING)
            (setv item (Item itemHashMap))
            (basketReview.addItem item))
          (return basketReview))
        (return None))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "getBasketReview" e))
        (return None)))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.ShippingAddressData [ShippingAddressData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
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
    (stringBuffer.append ShippingMethodData.GROUP)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append UserData.USERNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (StoreFrontData.getInstance) NAME))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.ID)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.NUMBER)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.NEWORUSED)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.SUMMARY)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.DISTRIBUTOR)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.IDUSEDBYDISTRIBUTOR)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.PRODUCEDBY)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.PRODUCTIONDATE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.STARTPRODUCTIONDATE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.DESCRIPTION)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append self.basicItemData.KEYWORDS)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.CATEGORY)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.TYPE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.SMALLIMAGE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.MEDIUMIMAGE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.LARGEIMAGE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.WEIGHT)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.basicItemData.PRICE)
    (stringBuffer.append " VARCHAR(20) NOT NULL,")
    (stringBuffer.append self.basicItemData.COMMENT)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append self.basicItemData.CUSTOMS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.DOWNLOADS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append ShippingMethodData.COST)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.TAX)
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
    (stringBuffer.append entryData.SPECIAL)
    (stringBuffer.append " VARCHAR(255) ,")
    (stringBuffer.append OrderHistoryData.STATUS)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.CANCELINFO)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.CANCELTYPE)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append OrderHistoryData.SHIPPEDDATE)
    (stringBuffer.append " BIGINT(19) UNSIGNED ,")
    (stringBuffer.append OrderHistoryData.ORDERDATE)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append OrderHistoryData.TRANSDATE)
    (stringBuffer.append " BIGINT(19) UNSIGNED ,")
    (stringBuffer.append OrderHistoryData.CANCELDATE)
    (stringBuffer.append " BIGINT(19) UNSIGNED ,")
    (stringBuffer.append "PRIMARY KEY(")
    (stringBuffer.append entryData.ID)
    (stringBuffer.append ") )")
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable")))
  (defn insert_j1 [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "insert" values)
    None)
  (defn insert [self #* args]
    (setv implementation (__class__.__dict__.get (+ "insert_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (insert #* args)))))

; from java.util.HashMap import HashMap
; from java.util.ListIterator import ListIterator
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.HistoryDbInitInfo import HistoryDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.address.ShippingAddressData import ShippingAddressData
; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface
; from org.allbinary.business.user.commerce.inventory.basket.BasketReview import BasketReview
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.Item import Item
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.inventory.order.OrderData import OrderData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.data.generator.OrderItemIdGenerator import OrderItemIdGenerator
; from org.allbinary.data.tables.TableDataFactory import TableDataFactory
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

