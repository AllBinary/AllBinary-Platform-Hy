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
; package org.allbinary.data.tables.user.commerce.inventory.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface [InventoryEntityInterface])
(defclass [java_inherited_overloads] InventoryEntity [#* (java_bases AbSqlBean InventoryEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "tableName_pInventoryEntity" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (setv self.tableName_pInventoryEntity "basicinventory")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.InventoryDbInitInfo [InventoryDbInitInfo])
    (. (super) (__init__ (InventoryDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName_pInventoryEntity)
    None)
  (defn insert [self #^ BasicArrayList values]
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
  (defn delete [self #^ str value]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "deleteWhere" self.basicItemData.ID value)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.commonStrings.delete))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e))))
    None)
  (defn getItems [self #^ StoreFrontInterface storeFrontInterface]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItem [BasicItem])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
      (self.logUtil.putF (+ "Getting Items For: " (if (is-not (setx _js (storeFrontInterface.getName)) None) _js "null")) self "getItems"))
    (setv itemVector (BasicArrayListD))
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (setv itemHashMapVector (java_super_call (super) "getRows" keysAndValues))
    (setv size (itemHashMapVector.size))
    (for [i (range 0 size)]
      (setv itemHashMap (itemHashMapVector.get i))
      (when (is-not itemHashMap None)
        (setv category (itemHashMap.get self.basicItemData.CATEGORY))
        (when (and (not (. (StringValidationUtil.getInstance) (isEmpty category))) (category.startswith (storeFrontInterface.getCategoryPath)))
          (itemVector.add (BasicItem itemHashMap)))))
    (return itemVector))
  (defn getItem [self #^ str id]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItem [BasicItem])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put self.basicItemData.ID id)
    (setv itemHashMap (java_super_call (super) "getRow" keysAndValues))
    (if (is-not itemHashMap None)
      (return (BasicItem itemHashMap))
      (return None))
    None)
  (defn getWeight [self #^ str id]
    (return (java_super_call (super) "getField" self.basicItemData.ID id self.basicItemData.WEIGHT)))
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append self.tableName_pInventoryEntity)
    (stringBuffer.append self.sqlStrings.START)
    (stringBuffer.append self.basicItemData.ID)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.NUMBER)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.INBASKETS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.WEIGHT)
    (stringBuffer.append " VARCHAR(20) NOT NULL,")
    (stringBuffer.append (. (EntryData.getInstance) ENABLE))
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
    (stringBuffer.append (. (EntryData.getInstance) LASTMODIFIED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) TIMECREATED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.PRICE)
    (stringBuffer.append " VARCHAR(20) NOT NULL,")
    (stringBuffer.append self.basicItemData.COMMENT)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append self.basicItemData.CUSTOMS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.DOWNLOADS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.GROUPS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.OPTIONS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.PERMISSIONS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.basicItemData.SPECIALS)
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.sqlStrings.PRIMARY_KEY)
    (stringBuffer.append self.basicItemData.ID)
    (stringBuffer.append self.sqlStrings.END)
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (java_super_call (super) "updateWhere" self.basicItemData.ID (updatedValues.get self.basicItemData.ID) updatedValues)
    None)
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable")))
  (defn deleteWhere [self #^ str key #^ str value]
    (java_super_call (super) "deleteWhere" key value)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.InventoryDbInitInfo import InventoryDbInitInfo
; from org.allbinary.business.user.commerce.inventory.item.BasicItem import BasicItem
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

