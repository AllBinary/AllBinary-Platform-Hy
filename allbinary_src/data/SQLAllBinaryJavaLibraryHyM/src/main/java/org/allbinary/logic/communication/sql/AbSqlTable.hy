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
; package org.allbinary.logic.communication.sql
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import org.allbinary.logic.communication.sql.AbSqlBasic [AbSqlBasic])
(defclass [java_inherited_overloads] AbSqlTable [AbSqlBasic]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    (. (vars self) (setdefault "METHOD_CREATED_TABLE" None))
    (. (vars self) (setdefault "METHOD_DROP_TABLE" None))
    (. (vars self) (setdefault "TABLE_CREATION_SUCCESS" None))
    (. (vars self) (setdefault "DROPPED_SUCCESS" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "tableName" (vars self))
      (setv self.tableName None))
    (setv self.METHOD_CREATED_TABLE "createTable()")
    (setv self.METHOD_DROP_TABLE "dropTable()")
    (setv self.TABLE_CREATION_SUCCESS "Table Creation Successful: ")
    (setv self.DROPPED_SUCCESS " Dropped Successfully")
    None)
  (defn __init__ [self databaseConnectionInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (. (super) (__init__ databaseConnectionInfoInterface))
    (__class__._init_fields self)
    None)
  (defn setTableName [self tableName]
    (setv self.tableName tableName)
    None)
  (defn getTableName [self]
    (return self.tableName))
  (defn createTable [self data]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_createTable_unlocked") (__get__ self __class__)) data)))
    None)
  (defn _createTable_unlocked [self data]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.executeSQLStatement data)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF (+ self.TABLE_CREATION_SUCCESS self.tableName " with statement: " data) self self.METHOD_CREATED_TABLE))
      (return (+ self.tableName (str self.sqlStrings.CREATE_RETURN)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ "Table Creation Failed: " self.tableName " with statement: " data) self self.METHOD_CREATED_TABLE e))
        (return (+ "Failed to Create " self.tableName " table."))))
    None)
  (defn dropTable [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_dropTable_unlocked") (__get__ self __class__)))))
    None)
  (defn _dropTable_unlocked [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv sqlStatement (+ (str self.sqlStrings.DROP_TABLE) self.tableName))
    (try
      (self.executeSQLStatement sqlStatement)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF (+ (str self.SUCCESS_SQL_STATEMENT) sqlStatement) self self.METHOD_DROP_TABLE))
      (return (+ self.tableName self.DROPPED_SUCCESS))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (str self.FAILED_SQL_STATEMENT) sqlStatement) self self.METHOD_DROP_TABLE e))
        (return (+ "Failed to Drop " self.tableName " table."))))
    None))

; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

