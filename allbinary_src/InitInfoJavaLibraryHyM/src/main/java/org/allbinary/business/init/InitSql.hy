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
; package org.allbinary.business.init
(import __future__ [annotations])
(import threading)
(defclass InitSql []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.sql.SqlStrings [SqlStrings])
    (import org.allbinary.logic.communication.sql.SqlTypeStrings [SqlTypeStrings])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.sqlTypeStrings (SqlTypeStrings.getInstance))
    (setv self.sqlStrings (SqlStrings.getInstance))
    (setv self.stdUtil (StdUtil.getInstance))
    (setv self.INSERT "insert")
    (setv self.UPDATE "update")
    (when (not-in "databaseConnectionInfoInterface" (vars self))
      (setv self.databaseConnectionInfoInterface None))
    (when (not-in "userid" (vars self))
      (setv self.userid None))
    (when (not-in "password" (vars self))
      (setv self.password None))
    (when (not-in "tableName" (vars self))
      (setv self.tableName None))
    (when (not-in "conn" (vars self))
      (setv self.conn None))
    (when (not-in "useridAndPassword" (vars self))
      (setv self.useridAndPassword False))
    (setv self.SUCCESS_SQL_STATEMENT "Success\nSQL Statement: ")
    (setv self.FAILED_SQL_STATEMENT "Failed\nSQL Statement: ")
    (setv self.INIT_SQL "InitSql")
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.EQUAL_QUOTE "=\"")
    (setv self.METHOD_GET_ROW "getRow()")
    (setv self.METHOD_UPDATE_WHERE "updateWhere()")
    (setv self.ROW_VALUE_LABEL "Row Value: ")
    (setv self.NO_RESULTS_IN_RESULT_SET "No Results in ResultSet")
    (setv self.INSERT_END "')")
    None)
  (defn __init__ [self databaseConnectionInfoInterface]
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (__class__._init_fields self)
    (self.setDatabaseConnectionInfoInterface databaseConnectionInfoInterface)
    None)
  (defn setTable [self tableName]
    (setv self.tableName tableName)
    None)
  (defn setDatabaseConnectionInfoInterface [self databaseConnectionInfoInterface]
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (setv self.databaseConnectionInfoInterface databaseConnectionInfoInterface)
    None)
  (defn createTable [self tableData]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Creating Table: ")
      (stringBuffer.append tableData)
      (PreLogUtil.put (str stringBuffer) self.INIT_SQL "createTable()")
      (self.executeSQLStatement tableData)
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "createTable()" e))
        (return False)))
    None)
  (defn dropTable [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv sqlStatement (+ (str self.sqlStrings.DROP_TABLE) self.tableName))
    (try
      (self.executeSQLStatement sqlStatement)
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "dropTables()" e))
        (return False)))
    None)
  (defn getRow [self keysAndValues]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.SELECT_ALL_FROM)
    (stringBuffer.append self.tableName)
    (stringBuffer.append self.sqlStrings.WHERE)
    (try
      (setv result None)
      (setv set (keysAndValues.keySet))
      (setv keyArray (set.toArray))
      (setv size (len keyArray))
      (for [i (range 0 size)]
        (setv key (get keyArray i))
        (setv value (str (keysAndValues.get key)))
        (stringBuffer.append key)
        (stringBuffer.append self.sqlStrings.EQUAL_QUOTE)
        (stringBuffer.append (self.getValue value))
        (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
        (when (< i (- size 1))
          (stringBuffer.append self.sqlStrings.AND)))
      (setv sqlStatement (str stringBuffer))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (PreLogUtil.put (+ (str self.sqlStrings.SQL_STATEMENT_LABEL) sqlStatement) self.INIT_SQL self.METHOD_GET_ROW))
      (setv rset (self.executeSQLStatement sqlStatement))
      (setv resultSetMetaData (rset.getMetaData))
      (while (rset.next)
        (setv result (self.stdUtil.createHashMap))
        (setv columnCount (resultSetMetaData.getColumnCount))
        (for [index (range 1 (+ columnCount 1))]
          (setv columnName (resultSetMetaData.getColumnName index))
          (setv field (rset.getString columnName))
          (result.put columnName field))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (PreLogUtil.put (+ self.ROW_VALUE_LABEL (str result)) self.INIT_SQL self.METHOD_GET_ROW))
        (return result))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
        (PreLogUtil.put self.NO_RESULTS_IN_RESULT_SET self.INIT_SQL self.METHOD_GET_ROW))
      (return None)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE (+ self.FAILED_SQL_STATEMENT (str stringBuffer)) self.INIT_SQL self.METHOD_GET_ROW e))
        (return None)))
    None)
  (defn updateWhere [self key value updatedKeyValuePairs]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_updateWhere_unlocked") (__get__ self __class__)) key value updatedKeyValuePairs)))
    None)
  (defn _updateWhere_unlocked [self key value updatedKeyValuePairs]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.UPDATE)
    (stringBuffer.append self.tableName)
    (stringBuffer.append self.sqlStrings.SET)
    (try
      (setv columnArray (. (updatedKeyValuePairs.keySet) (toArray)))
      (setv size (len columnArray))
      (for [i (range 0 size)]
        (setv columnName (str (get columnArray i)))
        (stringBuffer.append self.commonSeps.SPACE)
        (stringBuffer.append columnName)
        (stringBuffer.append self.EQUAL_QUOTE)
        (setv columnValue (updatedKeyValuePairs.get columnName))
        (if (is columnValue None)
          (setv columnValue self.stringUtil.EMPTY_STRING)
          None)
        (stringBuffer.append (self.getValue columnValue))
        (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
        (when (< i (- size 1))
          (stringBuffer.append self.commonSeps.COMMA)))
      (stringBuffer.append self.sqlStrings.WHERE)
      (stringBuffer.append key)
      (stringBuffer.append self.sqlStrings.EQUAL_QUOTE)
      (stringBuffer.append (self.getValue value))
      (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
      (setv sqlStatement (str stringBuffer))
      (self.executeSQLStatement sqlStatement)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (PreLogUtil.put (+ self.SUCCESS_SQL_STATEMENT sqlStatement) self.INIT_SQL self.METHOD_UPDATE_WHERE))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE (+ self.FAILED_SQL_STATEMENT (str stringBuffer)) self.INIT_SQL self.METHOD_UPDATE_WHERE e))))
    None)
  (defn insert [self values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.INSERT_INTO)
    (stringBuffer.append self.tableName)
    (stringBuffer.append self.sqlStrings.VALUES)
    (try
      (setv size (values.size))
      (for [i (range 0 (- size 1))]
        (setv value (self.getValue (values.get i)))
        (stringBuffer.append value)
        (stringBuffer.append self.sqlStrings.SINGLE_QUOTE_COMMA_SEP))
      (setv value (self.getValue (values.get (- (values.size) 1))))
      (stringBuffer.append value)
      (stringBuffer.append self.INSERT_END)
      (setv sqlStatement (str stringBuffer))
      (self.executeSQLStatement sqlStatement)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (PreLogUtil.put (+ self.SUCCESS_SQL_STATEMENT sqlStatement) self.INIT_SQL self.INSERT))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE (+ self.FAILED_SQL_STATEMENT (str stringBuffer)) self.INIT_SQL self.INSERT e))))
    None)
  (defn getValue [self value]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getValue_unlocked") (__get__ self __class__)) value)))
    None)
  (defn _getValue_unlocked [self value]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (if (. (StringValidationUtil.getInstance) (isEmpty value))
      (return self.stringUtil.EMPTY_STRING)
      (return value))
    None)
  (defn executeSQLStatement [self statement]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (is self.conn None)
        (self.initialize))
      (setv stmt (self.conn.createStatement))
      (stmt.execute statement)
      (setv rset (stmt.getResultSet))
      (stmt.close)
      (return rset)
      (except [e SQLException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "executeSQLStatement()" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "executeSQLStatement()" e))
        (raise e)))
    None)
  (defn createConnection [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (if (= self.useridAndPassword True)
        (setv self.conn (DriverManager.getConnection (self.databaseConnectionInfoInterface.getUrl) self.userid self.password))
        (setv self.conn (DriverManager.getConnection (self.databaseConnectionInfoInterface.getUrl))))
      (except [se SQLException]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "createConnection()" se)
        (raise se)))
    None)
  (defn initialize [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (try
        (setv jdbcDriver (self.databaseConnectionInfoInterface.getJdbcDriver))
        (PreLogUtil.put (str (. (StringMaker) (append "Loading DbConnnectionInfo: ") (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.databaseConnectionInfoInterface)))) (append " Driver: ") (append jdbcDriver))) self.INIT_SQL "initialize()")
        (. ((fn [jname] (getattr (__import__ jname :fromlist ["*"]) (get (jname.rsplit "." 1) (- 1)))) jdbcDriver) (newInstance))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
            (PreLogUtil.putOE (+ "LoadDriver Failed: " (str (self.databaseConnectionInfoInterface.getJdbcDriver))) self.INIT_SQL "initialize()" e))
          (raise e)))
      (when (and (is self.userid None) (is self.password None))
        (setv self.useridAndPassword True))
      (self.createConnection)
      (except [se Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.INIT_SQL "initialize()" se))
        (raise se)))
    None)
  (defn getDatabaseConnectionInfoInterface [self]
    (import org.allbinary.business.init.db.DatabaseConnectionInfoInterface [DatabaseConnectionInfoInterface])
    (return self.databaseConnectionInfoInterface)))

; from java.sql.Connection import Connection
; from java.sql.DriverManager import DriverManager
; from java.sql.ResultSet import ResultSet
; from java.sql.ResultSetMetaData import ResultSetMetaData
; from java.sql.SQLException import SQLException
; from java.sql.Statement import Statement
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.init.db.DatabaseConnectionInfoInterface import DatabaseConnectionInfoInterface
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.communication.sql.SqlStrings import SqlStrings
; from org.allbinary.logic.communication.sql.SqlTypeStrings import SqlTypeStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings

