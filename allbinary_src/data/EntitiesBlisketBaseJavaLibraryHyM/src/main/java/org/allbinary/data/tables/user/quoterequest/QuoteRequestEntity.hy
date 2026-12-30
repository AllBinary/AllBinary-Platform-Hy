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
; package org.allbinary.data.tables.user.quoterequest
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityInterface [QuoteRequestEntityInterface])
(defclass [java_inherited_overloads] QuoteRequestEntity [#* (java_bases AbSqlBean QuoteRequestEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName_pQuoteRequestEntity" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName_pQuoteRequestEntity "quoterequest")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName_pQuoteRequestEntity)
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
  (defn get [self #^ str userName #^ int id]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.quoterequest.QuoteRequestData [QuoteRequestData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.quoterequest.QuoteRequest [QuoteRequest])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv row (. (StdUtil.getInstance) (createHashMap)))
    (row.put UserData.USERNAME userName)
    (row.put (. (QuoteRequestData.getInstance) ID) (java_str id))
    (setv quoteRequestHashMap (java_super_call (super) "getRow" row))
    (if (is-not quoteRequestHashMap None)
      (return (QuoteRequest quoteRequestHashMap))
      (return None))
    None)
  (defn getIds [self #^ str userName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.quoterequest.QuoteRequestData [QuoteRequestData])
    (import org.allbinary.business.user.UserData [UserData])
    (return (java_super_call (super) "getColumnWhere" (. (QuoteRequestData.getInstance) ID) UserData.USERNAME userName)))
  (defn deleteWhere [self #^ str key #^ str value]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "deleteWhere" key value)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "deleteWhere"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "deleteWhere" e))))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.quoterequest.QuoteRequestData [QuoteRequestData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv quoteRequestData (QuoteRequestData.getInstance))
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.tableName_pQuoteRequestEntity) (append self.sqlStrings.START))
    (. (stringBuffer.append quoteRequestData.ID) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL))
    (stringBuffer.append UserData.USERNAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append quoteRequestData.PROJECT_INFO)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append quoteRequestData.CUSTOMER_COMMENTS)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append quoteRequestData.BUDGET)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append quoteRequestData.TIMEFRAME)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append quoteRequestData.COMMENTS)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) TIMECREATED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) LASTMODIFIED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.sqlStrings.PRIMARY_KEY)
    (stringBuffer.append quoteRequestData.ID)
    (stringBuffer.append self.sqlStrings.END)
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (setv result (java_new_string (java_super_call (super) "dropTable")))
    (return result))
  (defn update [self #^ str userName #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (java_super_call (super) "updateWhere" UserData.USERNAME userName updatedValues)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.business.quoterequest.QuoteRequestData import QuoteRequestData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.quoterequest.QuoteRequest import QuoteRequest
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

