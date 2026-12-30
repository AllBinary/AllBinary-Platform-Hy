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
(import time)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.ClassLoader [ClassLoader])
(defclass AbSqlBasic []
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool [SqlConnectionPool])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.sqlConnectionPool (SqlConnectionPool.getInstance))
    (when (not-in "databaseConnectionInfoInterface" (vars self))
      (setv self.databaseConnectionInfoInterface None))
    (when (not-in "connectAttemptCounter" (vars self))
      (setv self.connectAttemptCounter 0))
    (when (not-in "conn" (vars self))
      (setv self.conn None))
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.stdUtil (StdUtil.getInstance))
    (setv self.sqlTypeStrings (SqlTypeStrings.getInstance))
    (setv self.sqlStrings (SqlStrings.getInstance))
    (setv self.INSERT "insert")
    (setv self.UPDATE "update")
    (setv self.FAILED_SQL_STATEMENT "Failed\nSQL Statement: ")
    (setv self.SUCCESS_SQL_STATEMENT "Success\nSQL Statement: ")
    (setv self.METHOD_EXECUTED_SQL_STATEMENT "executedSQLStatement")
    (setv self.METHOD_CREATE "create")
    (setv self.DATABASE_CREATED_LABEL "Database Created: ")
    (setv self.DATABASE_CREATION_FAILED_LABEL "Database Creation Failed: ")
    (setv self.SQL_CONNECTION_FAILED "SQL Connection Failed")
    (setv self.SQL_CONNECTION_RETRYING "SQL Connection Retrying")
    (setv self.SQL_CONNECTION_RETRY "SQL Connection Retry")
    (setv self.METHOD_CREATE_CONNECTION "createConnection()")
    (setv self.METHOD_INITIALIZE "initialize")
    (setv self.LOAD_JDBC_DRIVER_FAILED_LABEL "Load JDBC Driver Failed: ")
    None)
  (defn __init__ [self #^ DbConnectionInfo databaseConnectionInfoInterface]
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (__class__._init_fields self)
    (setv self.databaseConnectionInfoInterface databaseConnectionInfoInterface)
    (setv self.connectAttemptCounter 0)
    (setv self.conn None)
    None)
  (defn executeSQLStatement [self #^ str statement]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.initialize)
      (setv stmt (self.conn.createStatement))
      (stmt.execute statement)
      (setv rset (stmt.getResultSet))
      (stmt.close)
      (setv tempConnection self.conn)
      (setv self.conn None)
      (self.sqlConnectionPool.add (. (self.getDatabaseConnectionInfoInterface) (getUrl)) tempConnection)
      (return rset)
      (except [e SQLException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not statement None) statement "null")) self self.METHOD_EXECUTED_SQL_STATEMENT e))
        (self.conn.close)
        (setv self.conn None)
        (raise e)))
    None)
  (defn create [self #^ str databaseName]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.executeSQLStatement (+ (if (is-not self.sqlStrings.CREATE_DATABASE None) self.sqlStrings.CREATE_DATABASE "null") (if (is-not databaseName None) databaseName "null")))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF (+ (if (is-not self.DATABASE_CREATED_LABEL None) self.DATABASE_CREATED_LABEL "null") (if (is-not databaseName None) databaseName "null")) self self.METHOD_CREATE))
      (return (+ (if (is-not databaseName None) databaseName "null") (if (is-not self.sqlStrings.CREATE_RETURN None) self.sqlStrings.CREATE_RETURN "null")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.DATABASE_CREATION_FAILED_LABEL None) self.DATABASE_CREATION_FAILED_LABEL "null") (if (is-not databaseName None) databaseName "null")) self self.METHOD_CREATE e))
        (return (+ (if (is-not self.DATABASE_CREATION_FAILED_LABEL None) self.DATABASE_CREATION_FAILED_LABEL "null") (if (is-not databaseName None) databaseName "null")))))
    None)
  (defn createConnection [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv self.conn (self.sqlConnectionPool.get (. (self.getDatabaseConnectionInfoInterface) (getUrl))))
      (except [se SQLException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put self.SQL_CONNECTION_RETRYING self self.METHOD_CREATE_CONNECTION se))
        (try
          (. (threading.current_thread) (sleep 2000))
          (when (< self.connectAttemptCounter 10)
            (setv self.connectAttemptCounter (if (!= self.connectAttemptCounter 2147483647) (+ self.connectAttemptCounter 1) (- 2147483648)))
            (self.initialize))
          (except [e Exception]
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
              (self.logUtil.put (+ (if (is-not self.SQL_CONNECTION_RETRY None) self.SQL_CONNECTION_RETRY "null") (if (is-not (setx _js (str se)) None) _js "null")) self self.METHOD_CREATE_CONNECTION e))))))
    None)
  (defn initialize [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when True
        (try
          (setv loader (. (threading.current_thread) (getContextClassLoader)))
          (setv jdbcDriverClass (loader.loadClass (. (self.getDatabaseConnectionInfoInterface) (getJdbcDriver))))
          (jdbcDriverClass)
          (except [e Exception]
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
              (self.logUtil.put (+ (if (is-not self.LOAD_JDBC_DRIVER_FAILED_LABEL None) self.LOAD_JDBC_DRIVER_FAILED_LABEL "null") (if (is-not (setx _js (. (self.getDatabaseConnectionInfoInterface) (getJdbcDriver))) None) _js "null")) self self.METHOD_INITIALIZE e)))))
      (self.createConnection)
      (except [se Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put self.SQL_CONNECTION_FAILED self self.METHOD_INITIALIZE se))))
    None)
  (defn getDatabaseConnectionInfoInterface [self]
    (import org.allbinary.business.init.db.DatabaseConnectionInfoInterface [DatabaseConnectionInfoInterface])
    (return self.databaseConnectionInfoInterface))
  (defn setDatabaseConnectionInfoInterface [self #^ DbConnectionInfo databaseConnectionInfoInterface]
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (setv self.databaseConnectionInfoInterface databaseConnectionInfoInterface)
    None))

; from java.sql.Connection import Connection
; from java.sql.ResultSet import ResultSet
; from java.sql.SQLException import SQLException
; from java.sql.Statement import Statement
; from org.allbinary.business.init.db.DatabaseConnectionInfoInterface import DatabaseConnectionInfoInterface
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool import SqlConnectionPool
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(import org.allbinary.logic.communication.sql.SqlTypeStrings [SqlTypeStrings])
(import org.allbinary.logic.communication.sql.SqlStrings [SqlStrings])

