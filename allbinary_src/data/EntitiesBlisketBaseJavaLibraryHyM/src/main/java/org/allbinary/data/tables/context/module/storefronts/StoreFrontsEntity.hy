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
; package org.allbinary.data.tables.context.module.storefronts
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityInterface [StoreFrontsEntityInterface])
(defclass [java_inherited_overloads] StoreFrontsEntity [#* (java_bases AbSqlBean StoreFrontsEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "storefronts")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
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
  (defn getStoreFrontInterface [self #^ str name]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFront [StoreFront])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) name)
    (setv storeHashMap (java_super_call (super) "getRow" keysAndValues))
    (if (is-not storeHashMap None)
      (return (StoreFront storeHashMap))
      (return (StoreFront)))
    None)
  (defn getStoreFrontNames [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (setv storeFrontNames (java_super_call (super) "getColumn" (. (StoreFrontData.getInstance) NAME)))
    (return storeFrontNames))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (java_super_call (super) "updateWhere" (. (StoreFrontData.getInstance) NAME) (updatedValues.get (. (StoreFrontData.getInstance) NAME)) updatedValues)
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv storeFrontData (StoreFrontData.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append self.tableName)
    (stringBuffer.append self.sqlStrings.START)
    (stringBuffer.append storeFrontData.NAME)
    (stringBuffer.append self.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.HOMEHOSTNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.HOMEHOSTNAMEPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.HOSTNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.HOSTNAMEPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTHOMEHOSTNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTHOMEHOSTNAMEPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTHOSTNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTHOSTNAMEPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.IMAGEPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.STATICPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.CATEGORYPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.INVENTORYCONTROL)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.CONFIGURATION)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append storeFrontData.SUBSTORES)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TAGLOCATION)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.PACKAGELOCATION)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.FTP)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.FTPPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.FTPUSERNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.FTPPASSWORD)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTFTP)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTFTPPATH)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTFTPUSERNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append storeFrontData.TESTFTPPASSWORD)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) TIMECREATED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) (getInstance) LASTMODIFIED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.sqlStrings.PRIMARY_KEY)
    (stringBuffer.append storeFrontData.NAME)
    (stringBuffer.append self.sqlStrings.END)
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFront import StoreFront
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

