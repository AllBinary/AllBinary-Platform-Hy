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
; package org.allbinary.data.tables.advertisement.campaign.internal
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityInterface [AdvertisementCampaignInternalEntityInterface])
(defclass [java_inherited_overloads] AdvertisementCampaignInternalEntity [#* (java_bases AbSqlBean AdvertisementCampaignInternalEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "adCampaignInternal")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
    None)
  (defn delete [self #^ str value]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "deleteWhere" (. (StoreFrontData.getInstance) NAME) value)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.commonStrings.delete))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e))))
    None)
  (defn getCampaignsInStore [self #^ str storeName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaign [AdvertisementCampaign])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface [AdvertisementCampaignInterface])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaigns [AdvertisementCampaigns])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface [AdvertisementCampaignsInterface])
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
        (vector.add (AdvertisementCampaign hashMap))))
    (return (AdvertisementCampaigns vector)))
  (defn get [self #^ str storeName #^ str name]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaign [AdvertisementCampaign])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData [AdvertisementCampaignData])
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface [AdvertisementCampaignInterface])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
    (keysAndValues.put (. (AdvertisementCampaignData.getInstance) NAME) name)
    (setv hashMap (java_super_call (super) "getRow" keysAndValues))
    (if (is-not hashMap None)
      (return (AdvertisementCampaign hashMap))
      (return None))
    None)
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (java_super_call (super) "updateWhere" (. (EntryData.getInstance) (getInstance) ID) (updatedValues.get (. (EntryData.getInstance) (getInstance) ID)) updatedValues)
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData [AdvertisementCampaignData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.time.TimeData [TimeData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv entryData (. (EntryData.getInstance) (getInstance)))
    (setv advertisementCampaignData (AdvertisementCampaignData.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append (self.getTableName))
    (stringBuffer.append self.sqlStrings.START)
    (. (stringBuffer.append entryData.ID) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append (. (StoreFrontData.getInstance) NAME)) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append advertisementCampaignData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append advertisementCampaignData.DESCRIPTION) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append advertisementCampaignData.CONFIG) (append self.sqlTypeStrings.BLOB_NOT_NULL) (append (. (TimeData.getInstance) START)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append (. (TimeData.getInstance) END)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append entryData.TIMECREATED) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append entryData.LASTMODIFIED) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append entryData.ID) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (setv returnStr (java_super_call (super) "createTable" (self.createTableStatement)))
    (return returnStr))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable")))
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "insert" values)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.advertisement.campaign.AdvertisementCampaign import AdvertisementCampaign
; from org.allbinary.business.advertisement.campaign.AdvertisementCampaignData import AdvertisementCampaignData
; from org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface import AdvertisementCampaignInterface
; from org.allbinary.business.advertisement.campaign.AdvertisementCampaigns import AdvertisementCampaigns
; from org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface import AdvertisementCampaignsInterface
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.business.time.TimeData import TimeData
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

