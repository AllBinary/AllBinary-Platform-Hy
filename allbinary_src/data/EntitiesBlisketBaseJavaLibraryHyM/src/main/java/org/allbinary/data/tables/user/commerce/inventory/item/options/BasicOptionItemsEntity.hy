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
; package org.allbinary.data.tables.user.commerce.inventory.item.options
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityInterface [BasicOptionItemsEntityInterface])
(defclass [java_inherited_overloads] BasicOptionItemsEntity [#* (java_bases AbSqlBean BasicOptionItemsEntityInterface)]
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
    (setv self.tableName "basicoptionitems")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.InventoryDbInitInfo [InventoryDbInitInfo])
    (. (super) (__init__ (InventoryDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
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
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData [BasicOptionItemData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.tableName) (append self.sqlStrings.START) (append self.basicItemData.ID) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL))
    (. (stringBuffer.append BasicOptionItemData.OPTION_ONE_TITLE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.DEFAULT_OPTION_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.DEFAULT_OPTION_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL))
    (. (stringBuffer.append BasicOptionItemData.OPTION_ONE_ONE_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_ONE_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_TWO_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_TWO_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_THREE_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_THREE_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_FOUR_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_FOUR_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_FIVE_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_FIVE_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_SIX_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_SIX_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_SEVEN_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_SEVEN_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_EIGHT_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_EIGHT_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_NINE_ITEM) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append BasicOptionItemData.OPTION_ONE_NINE_VALUE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append (. (EntryData.getInstance) TIMECREATED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append (. (EntryData.getInstance) LASTMODIFIED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append self.basicItemData.ID) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (java_super_call (super) "updateWhere" self.basicItemData.ID (updatedValues.get self.basicItemData.ID) updatedValues)
    None)
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.InventoryDbInitInfo import InventoryDbInitInfo
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData import BasicOptionItemData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

