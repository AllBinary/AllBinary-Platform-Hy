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
; package org.allbinary.data.tables.advertisement.areas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityInterface [AdvertisementAreasEntityInterface])
(defclass [java_inherited_overloads] AdvertisementAreasEntity [#* (java_bases AbSqlBean AdvertisementAreasEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "advertisements")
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
    (import org.allbinary.business.advertisement.area.AdvertisementArea [AdvertisementArea])
    (import org.allbinary.business.advertisement.area.AdvertisementAreaInterface [AdvertisementAreaInterface])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
    (setv hashMapVector (java_super_call (super) "getRows" keysAndValues))
    (setv vector (BasicArrayListD))
    (setv size (hashMapVector.size))
    (for [index (range 0 size)]
      (setv hashMap (hashMapVector.get index))
      (when (is-not hashMap None)
        (vector.add (AdvertisementArea hashMap))))
    (return vector))
  (defn get_j2 [self #^ str storeName #^ str advertisementAreaName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.advertisement.area.AdvertisementArea [AdvertisementArea])
    (import org.allbinary.business.advertisement.area.AdvertisementAreaData [AdvertisementAreaData])
    (import org.allbinary.business.advertisement.area.AdvertisementAreaInterface [AdvertisementAreaInterface])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
    (keysAndValues.put (. (AdvertisementAreaData.getInstance) NAME) advertisementAreaName)
    (setv hashMap (java_super_call (super) "getRow" keysAndValues))
    (if (is-not hashMap None)
      (return (AdvertisementArea hashMap))
      (return None))
    None)
  (defn get [self #* args]
    (setv implementation (__class__.__dict__.get (+ "get_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (get #* args))))
  (defn createTableStatement [self]
    (import org.allbinary.business.advertisement.area.AdvertisementAreaData [AdvertisementAreaData])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData [AdvertisementCampaignData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv advertisementAreaData (AdvertisementAreaData.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append (self.getTableName))
    (stringBuffer.append self.sqlStrings.START)
    (. (stringBuffer.append advertisementAreaData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append (. (StoreFrontData.getInstance) NAME)) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append advertisementAreaData.DESCRIPTION) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append advertisementAreaData.CONSTRAINTS) (append self.sqlTypeStrings.BLOB_NOT_NULL) (append (. (AdvertisementCampaignData.getInstance) NAME)) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append (. (EntryData.getInstance) TIMECREATED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append (. (EntryData.getInstance) LASTMODIFIED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append advertisementAreaData.NAME) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (setv returnStr (java_super_call (super) "createTable" (self.createTableStatement)))
    (return returnStr))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.advertisement.area.AdvertisementAreaData [AdvertisementAreaData])
    (java_super_call (super) "updateWhere" (. (AdvertisementAreaData.getInstance) NAME) (updatedValues.get (. (AdvertisementAreaData.getInstance) NAME)) updatedValues)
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
; from org.allbinary.business.advertisement.area.AdvertisementArea import AdvertisementArea
; from org.allbinary.business.advertisement.area.AdvertisementAreaData import AdvertisementAreaData
; from org.allbinary.business.advertisement.area.AdvertisementAreaInterface import AdvertisementAreaInterface
; from org.allbinary.business.advertisement.campaign.AdvertisementCampaignData import AdvertisementCampaignData
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

