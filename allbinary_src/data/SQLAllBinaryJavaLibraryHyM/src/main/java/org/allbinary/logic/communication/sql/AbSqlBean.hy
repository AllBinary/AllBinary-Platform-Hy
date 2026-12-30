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
(import org.allbinary.logic.communication.sql.AbSqlRow [AbSqlRow])
(defclass [java_inherited_overloads] AbSqlBean [AbSqlRow]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "METHOD_GET_FIELD" None))
    (. (vars self) (setdefault "METHOD_IS_SUBSET_OF_ENTRY" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.METHOD_GET_FIELD "getField")
    (setv self.METHOD_IS_SUBSET_OF_ENTRY "isSubsetOfEntry")
    None)
  (defn __init__ [self #^ DbConnectionInfo databaseConnectionInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (. (super) (__init__ databaseConnectionInfoInterface))
    (__class__._init_fields self)
    None)
  (defn getField_j3 [self #^ str key #^ str value #^ str requestedField]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.SELECT)
    (stringBuffer.append requestedField)
    (stringBuffer.append self.sqlStrings.FROM)
    (stringBuffer.append (self.getTableName))
    (stringBuffer.append self.sqlStrings.WHERE)
    (stringBuffer.append key)
    (stringBuffer.append self.sqlStrings.EQUAL_QUOTE)
    (stringBuffer.append value)
    (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
    (setv sqlStatement (str stringBuffer))
    (try
      (setv field self.stringUtil.EMPTY_STRING)
      (setv rset (self.executeSQLStatement sqlStatement))
      (while (rset.next)
        (setv field (rset.getString requestedField))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (stringBuffer.delete 0 (stringBuffer.length))
          (stringBuffer.append self.sqlStrings.SQL_STATEMENT_LABEL)
          (stringBuffer.append sqlStatement)
          (stringBuffer.append self.sqlStrings.FIELD_VALUE)
          (stringBuffer.append field)
          (self.logUtil.putF (str stringBuffer) self self.METHOD_GET_FIELD))
        (return field))
      (return None)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_GET_FIELD e))
        (return (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")))))
    None)
  (defn getField_j2 [self #^ HashMap keysAndValues #^ str requestedField]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.SELECT)
    (stringBuffer.append requestedField)
    (stringBuffer.append self.sqlStrings.FROM)
    (stringBuffer.append (self.getTableName))
    (stringBuffer.append self.sqlStrings.WHERE)
    (try
      (setv field self.stringUtil.EMPTY_STRING)
      (setv set (keysAndValues.keySet))
      (setv keyArray (set.toArray))
      (setv size (len keyArray))
      (setv key None)
      (setv value None)
      (for [i (range 0 size)]
        (setv key (get keyArray i))
        (setv value (java_new_string (keysAndValues.get key)))
        (stringBuffer.append key)
        (stringBuffer.append self.sqlStrings.EQUAL_QUOTE)
        (stringBuffer.append value)
        (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
        (when (< i (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (stringBuffer.append self.sqlStrings.AND)))
      (setv sqlStatement (str stringBuffer))
      (setv rset (self.executeSQLStatement sqlStatement))
      (while (rset.next)
        (setv field (rset.getString requestedField))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (stringBuffer.delete 0 (stringBuffer.length))
          (stringBuffer.append self.sqlStrings.SQL_STATEMENT_LABEL)
          (stringBuffer.append sqlStatement)
          (stringBuffer.append self.sqlStrings.FIELD_VALUE)
          (stringBuffer.append field)
          (self.logUtil.putF (str stringBuffer) self self.METHOD_GET_FIELD))
        (return field))
      (return None)
      (except [e Exception]
        (setv sqlStatement (str stringBuffer))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_GET_FIELD e))
        (return (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")))))
    None)
  (defn getField [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getField_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getField #* args))))
  (defn isSubsetOfEntry [self #^ str key #^ str value #^ HashMap columnsAndValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.SELECT)
    (try
      (setv keyArray (. (columnsAndValues.keySet) (toArray)))
      (setv size (len keyArray))
      (stringBuffer.append self.commonSeps.SPACE)
      (stringBuffer.append key)
      (for [i (range 0 size)]
        (stringBuffer.append self.commonSeps.SPACE)
        (stringBuffer.append (str (get keyArray i))))
      (stringBuffer.append self.sqlStrings.FROM)
      (stringBuffer.append (self.getTableName))
      (stringBuffer.append self.sqlStrings.WHERE)
      (stringBuffer.append key)
      (stringBuffer.append self.sqlStrings.EQUAL_QUOTE)
      (stringBuffer.append value)
      (stringBuffer.append self.sqlStrings.CLOSE_QUOTE)
      (setv sqlStatement (str stringBuffer))
      (setv rset (self.executeSQLStatement sqlStatement))
      (setv columnName None)
      (setv field None)
      (while (rset.next)
        (setv keyArray2 (. (columnsAndValues.keySet) (toArray)))
        (setv size2 (len keyArray2))
        (for [i (range 0 size2)]
          (setv columnName (str (get keyArray2 i)))
          (setv field (str (rset.getObject columnName)))
          (when (!= (java_compare_to field (columnsAndValues.get columnName)) 0)
            (return GLOBALS2.NOTASUBSET))))
      (if (!= (rset.getRow) 1)
        (return GLOBALS2.NOTASUBSET)
        (return GLOBALS2.ISASUBSET))
      (except [e Exception]
        (setv sqlStatement (str stringBuffer))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")) self self.METHOD_IS_SUBSET_OF_ENTRY e))
        (return (+ (if (is-not self.FAILED_SQL_STATEMENT None) self.FAILED_SQL_STATEMENT "null") (if (is-not sqlStatement None) sqlStatement "null")))))
    None))

; from java.sql.ResultSet import ResultSet
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

