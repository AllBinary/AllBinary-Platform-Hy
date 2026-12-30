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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.sql.AbSqlTable [AbSqlTable])
(defclass [java_inherited_overloads] AbSqlColumn [AbSqlTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "LARGEST_INT_VALUE_IN_COLUMN" None))
    (. (vars self) (setdefault "METHOD_GET_LARGETS_INTEGER_IN_COLUMN" None))
    (. (vars self) (setdefault "METHOD_GET_COLUMN" None))
    (. (vars self) (setdefault "METHOD_GET_COLUMN_WHERE" None))
    (. (vars self) (setdefault "INVALID_RESULT" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.LARGEST_INT_VALUE_IN_COLUMN "\nLargest Int Value in column: ")
    (setv self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN "getLargestIntegerInColumn")
    (setv self.METHOD_GET_COLUMN "getColumn")
    (setv self.METHOD_GET_COLUMN_WHERE "getColumnWhere")
    (setv self.INVALID_RESULT "-1")
    None)
  (defn __init__ [self #^ DbConnectionInfo databaseConnectionInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (. (super) (__init__ databaseConnectionInfoInterface))
    (__class__._init_fields self)
    None)
  (defn getLargestIntegerInColumnWhere [self #^ str columnName #^ str key #^ str value]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.SELECT)
    (stringBuffer.append columnName)
    (stringBuffer.append self.sqlStrings.FROM)
    (stringBuffer.append (self.getTableName))
    (stringBuffer.append self.sqlStrings.WHERE)
    (stringBuffer.append key)
    (stringBuffer.append self.sqlStrings.EQUAL_QUOTE)
    (stringBuffer.append value)
    (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
    (setv sqlStatement (str stringBuffer))
    (try
      (setv largest 0)
      (setv rset (self.executeSQLStatement sqlStatement))
      (while (rset.next)
        (setv intValue (rset.getInt columnName))
        (when (> intValue largest)
          (setv largest intValue)))
      (setv largestAsString (str (int largest)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append self.sqlStrings.SQL_STATEMENT_LABEL)
        (stringBuffer.append sqlStatement)
        (stringBuffer.append self.LARGEST_INT_VALUE_IN_COLUMN)
        (stringBuffer.append largestAsString)
        (self.logUtil.putF (str stringBuffer) self self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN))
      (return largestAsString)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN e))
        (return self.INVALID_RESULT)))
    None)
  (defn getColumn [self #^ str columnName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv column (BasicArrayListD))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.SELECT)
    (stringBuffer.append columnName)
    (stringBuffer.append self.sqlStrings.FROM)
    (stringBuffer.append (self.getTableName))
    (setv sqlStatement (str stringBuffer))
    (try
      (setv rset (self.executeSQLStatement sqlStatement))
      (while (rset.next)
        (setv field (str (rset.getObject columnName)))
        (column.add field))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append self.sqlStrings.SQL_STATEMENT_LABEL)
        (stringBuffer.append sqlStatement)
        (stringBuffer.append self.sqlStrings.COLUMN_VALUE)
        (stringBuffer.append (str column))
        (self.logUtil.putF (str stringBuffer) self self.METHOD_GET_COLUMN))
      (return column)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_GET_COLUMN e))
        (return column)))
    None)
  (defn getColumnWhere [self #^ str columnName #^ str key #^ str value]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.SELECT)
    (stringBuffer.append columnName)
    (stringBuffer.append self.sqlStrings.FROM)
    (stringBuffer.append (self.getTableName))
    (stringBuffer.append self.sqlStrings.WHERE)
    (stringBuffer.append key)
    (stringBuffer.append self.sqlStrings.EQUAL_QUOTE)
    (stringBuffer.append value)
    (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
    (setv sqlStatement (str stringBuffer))
    (setv column (BasicArrayListD))
    (setv rset None)
    (setv field None)
    (try
      (setv rset (self.executeSQLStatement sqlStatement))
      (while (rset.next)
        (setv field (str (rset.getObject columnName)))
        (column.add field))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append self.sqlStrings.SQL_STATEMENT_LABEL)
        (stringBuffer.append sqlStatement)
        (stringBuffer.append self.sqlStrings.COLUMN_VALUE)
        (stringBuffer.append (str column))
        (self.logUtil.putF (str stringBuffer) self self.METHOD_GET_COLUMN_WHERE))
      (return column)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_GET_COLUMN_WHERE e))
        (return column)))
    None))

; from java.sql.ResultSet import ResultSet
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

