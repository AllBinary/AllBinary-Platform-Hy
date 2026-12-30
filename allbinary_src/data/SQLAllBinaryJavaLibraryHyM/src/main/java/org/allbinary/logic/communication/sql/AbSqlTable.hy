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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.logic.communication.sql.AbSqlBasic [AbSqlBasic])
(defclass [java_inherited_overloads] AbSqlTable [AbSqlBasic]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    (. (vars self) (setdefault "METHOD_CREATED_TABLE" None))
    (. (vars self) (setdefault "METHOD_DROP_TABLE" None))
    (. (vars self) (setdefault "TABLE_CREATION_SUCCESS" None))
    (. (vars self) (setdefault "DROPPED_SUCCESS" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "tableName" (vars self))
      (setv self.tableName None))
    (setv self.METHOD_CREATED_TABLE "createTable()")
    (setv self.METHOD_DROP_TABLE "dropTable()")
    (setv self.TABLE_CREATION_SUCCESS "Table Creation Successful: ")
    (setv self.DROPPED_SUCCESS " Dropped Successfully")
    None)
  (defn __init__ [self #^ DbConnectionInfo databaseConnectionInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (. (super) (__init__ databaseConnectionInfoInterface))
    (__class__._init_fields self)
    None)
  (defn setTableName [self #^ str tableName]
    (setv self.tableName tableName)
    None)
  (defn getTableName [self]
    (return self.tableName))
  (defn createTable [self #^ str data]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (self.executeSQLStatement data)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.putF (+ (if (is-not self.TABLE_CREATION_SUCCESS None) self.TABLE_CREATION_SUCCESS "null") (if (is-not self.tableName None) self.tableName "null") " with statement: " (if (is-not data None) data "null")) self self.METHOD_CREATED_TABLE))
        (return (+ (if (is-not self.tableName None) self.tableName "null") (if (is-not self.sqlStrings.CREATE_RETURN None) self.sqlStrings.CREATE_RETURN "null")))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
            (self.logUtil.put (+ "Table Creation Failed: " (if (is-not self.tableName None) self.tableName "null") " with statement: " (if (is-not data None) data "null")) self self.METHOD_CREATED_TABLE e))
          (return (+ "Failed to Create " (if (is-not self.tableName None) self.tableName "null") " table.")))))
    None)
  (defn dropTable [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (setv sqlStatement (+ (if (is-not self.sqlStrings.DROP_TABLE None) self.sqlStrings.DROP_TABLE "null") (if (is-not self.tableName None) self.tableName "null")))
      (try
        (self.executeSQLStatement sqlStatement)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.putF (+ (if (is-not self.SUCCESS_SQL_STATEMENT None) self.SUCCESS_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_DROP_TABLE))
        (return (+ (if (is-not self.tableName None) self.tableName "null") (if (is-not self.DROPPED_SUCCESS None) self.DROPPED_SUCCESS "null")))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
            (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_DROP_TABLE e))
          (return (+ "Failed to Drop " (if (is-not self.tableName None) self.tableName "null") " table.")))))
    None))

; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

