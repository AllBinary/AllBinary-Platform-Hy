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
; package org.allbinary.data.tables.advertisement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.advertisement.AdvertisementsEntityInterface [AdvertisementsEntityInterface])
(defclass [java_inherited_overloads] AdvertisementsEntity [#* (java_bases AbSqlBean AdvertisementsEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    (. (vars self) (setdefault "_INDEX" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "advertisements")
    (setv self._INDEX "_index")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
    None)
  (defn delete [self #^ str value]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "deleteWhere" (. (EntryData.getInstance) ID) value)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.commonStrings.delete))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e))))
    None)
  (defn get_j1 [self #^ str storeName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
    (setv hashMapVector (java_super_call (super) "getRows" keysAndValues))
    (setv vector (BasicArrayListD))
    (setv size (hashMapVector.size))
    (for [index (range 0 size)]
      (setv hashMap (hashMapVector.get index)))
    (return vector))
  (defn get_j2 [self #^ str storeName #^ str advertismentName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.advertisement.AdvertisementData [AdvertisementData])
    (import org.allbinary.business.advertisement.AdvertisementInterface [AdvertisementInterface])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
    (keysAndValues.put (. (AdvertisementData.getInstance) NAME) advertismentName)
    (setv hashMap (java_super_call (super) "getRow" keysAndValues))
    (return None))
  (defn get [self #* args]
    (setv implementation (__class__.__dict__.get (+ "get_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (get #* args))))
  (defn createTableStatement [self]
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.business.advertisement.AdvertisementData [AdvertisementData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv advertisementData (AdvertisementData.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (. (stringBuffer.append (self.getTableName)) (append self.sqlStrings.START) (append advertisementData.NAME) (append self._INDEX) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append advertisementData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append (. (StoreFrontData.getInstance) NAME)) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append advertisementData.DESCRIPTION) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL))
    (. (stringBuffer.append DynamicObjectData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append (. (EntryData.getInstance) TIMECREATED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append (. (EntryData.getInstance) LASTMODIFIED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append advertisementData.NAME) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (setv returnStr (java_super_call (super) "createTable" (self.createTableStatement)))
    (return returnStr))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (java_super_call (super) "updateWhere" (. (EntryData.getInstance) ID) (updatedValues.get (. (EntryData.getInstance) ID)) updatedValues)
    None)
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable")))
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "insert" values)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.DynamicObjectData import DynamicObjectData
; from org.allbinary.business.advertisement.AdvertisementData import AdvertisementData
; from org.allbinary.business.advertisement.AdvertisementInterface import AdvertisementInterface
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

