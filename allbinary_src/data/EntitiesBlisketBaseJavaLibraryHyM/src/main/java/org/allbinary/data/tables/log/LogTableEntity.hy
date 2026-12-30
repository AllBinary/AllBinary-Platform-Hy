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
; package org.allbinary.data.tables.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.log.LogTableEntityInterface [LogTableEntityInterface])
(defclass [java_inherited_overloads] LogTableEntity [#* (java_bases AbSqlBean LogTableEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tableName_pLogTableEntity" None))
    None)
  (defn _init_fields [self]
    (setv self.tableName_pLogTableEntity "log")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.LogDbInitInfo [LogDbInitInfo])
    (. (super) (__init__ (LogDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName_pLogTableEntity)
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData [AbeHttpRequestInfoData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv abeHttpRequestInfoData (AbeHttpRequestInfoData.getInstance))
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.tableName_pLogTableEntity) (append self.sqlStrings.START) (append self.sqlStrings.ID) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append abeHttpRequestInfoData.HTTP_USER_AGENT) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append abeHttpRequestInfoData.REMOTE_HOST) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append abeHttpRequestInfoData.REMOTE_ADDRESS) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append abeHttpRequestInfoData.REQUEST_FILE_PATH) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append abeHttpRequestInfoData.REMOTE_PORT) (append self.sqlTypeStrings.MAX_INT_UNSIGNED_NOT_NULL) (append (. (EntryData.getInstance) TIMECREATED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append self.sqlStrings.ID) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn deleteWhere [self #^ str key #^ str value]
    (java_super_call (super) "deleteWhere" key value)
    None)
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "insert" values)
    None)
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.LogDbInitInfo import LogDbInitInfo
; from org.allbinary.logic.communication.http.request.AbeHttpRequestInfoData import AbeHttpRequestInfoData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList

