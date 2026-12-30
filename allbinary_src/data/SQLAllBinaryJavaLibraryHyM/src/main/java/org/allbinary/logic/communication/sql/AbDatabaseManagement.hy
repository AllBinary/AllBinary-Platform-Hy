; 
; To change this license header, choose License Headers in Project Properties. 
; To change this template file, choose Tools | Templates 
; and open the template in the editor.  
; Generated Code Do Not Modify
; package org.allbinary.logic.communication.sql
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(defclass [java_inherited_overloads] AbDatabaseManagement [AbSqlBean]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "sqlCommandLog" None))
    (. (vars self) (setdefault "GRANT_ALL" None))
    (. (vars self) (setdefault "DOT_STAR" None))
    (. (vars self) (setdefault "TO" None))
    (. (vars self) (setdefault "AT_LOCALHOST" None))
    (. (vars self) (setdefault "IDENTIFIED_BY" None))
    (. (vars self) (setdefault "WITH_GRANT_OPTION" None))
    (. (vars self) (setdefault "FAILED" None))
    (. (vars self) (setdefault "GET_HOST_NAME" None))
    (. (vars self) (setdefault "METHOD_ADD_USER" None))
    (. (vars self) (setdefault "METHOD_ADD_USERS" None))
    (. (vars self) (setdefault "METHOD_ADD_DB" None))
    (. (vars self) (setdefault "METHOD_ADD_DATABASES" None))
    (. (vars self) (setdefault "METHOD_ADD_TABLES" None))
    (. (vars self) (setdefault "UNABLE_TO_CREATE_USER" None))
    (. (vars self) (setdefault "UNABLE_TO_CREATE_DATABASE" None))
    (. (vars self) (setdefault "UNABLE_TO_CREATE_TABLES" None))
    (. (vars self) (setdefault "ADD_TABLES_RESULTS_LABEL" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.sqlCommandLog (StringMaker))
    (setv self.GRANT_ALL "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ")
    (setv self.DOT_STAR ".*")
    (setv self.TO " TO ")
    (setv self.AT_LOCALHOST "@localhost")
    (setv self.IDENTIFIED_BY " IDENTIFIED BY '")
    (setv self.WITH_GRANT_OPTION "' WITH GRANT OPTION")
    (setv self.FAILED "Failed")
    (setv self.GET_HOST_NAME "getHostName()")
    (setv self.METHOD_ADD_USER "addUser()")
    (setv self.METHOD_ADD_USERS "addUsers()")
    (setv self.METHOD_ADD_DB "addDb()")
    (setv self.METHOD_ADD_DATABASES "addDatabases()")
    (setv self.METHOD_ADD_TABLES "addTables()")
    (setv self.UNABLE_TO_CREATE_USER "Unable to Create User: ")
    (setv self.UNABLE_TO_CREATE_DATABASE "Unable to Create Database: ")
    (setv self.UNABLE_TO_CREATE_TABLES "Unable to Create Tables")
    (setv self.ADD_TABLES_RESULTS_LABEL "Add Table Results: ")
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "DbConnectionInfo")))))
      (__class__._constructor1_2 self #* args)
      (__class__._constructor1_1 self #* args))
    None)
  (defn _constructor1_1 [self #^ DatabaseConnectionInfoInterface databaseConnectionInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.DatabaseConnectionInfoInterface [DatabaseConnectionInfoInterface])
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (. (super) (__init__ databaseConnectionInfoInterface))
    (__class__._init_fields self)
    None)
  (defn _constructor1_2 [self #^ DbConnectionInfo connectionInfo]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
    (. (super) (__init__ connectionInfo))
    (__class__._init_fields self)
    None)
  (defn getHostName [self]
    (try
      (setv addr (InetAddress.getLocalHost))
      (return (addr.getHostName))
      (except [e Exception]
        (self.logUtil.put self.FAILED self self.GET_HOST_NAME e)
        (return None)))
    None)
  (defn addDbUser_j4 [self #^ str hostName #^ str db #^ str userName #^ str password]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.GRANT_ALL)
    (stringBuffer.append db)
    (stringBuffer.append self.DOT_STAR)
    (stringBuffer.append self.TO)
    (stringBuffer.append userName)
    (stringBuffer.append hostName)
    (stringBuffer.append self.IDENTIFIED_BY)
    (stringBuffer.append password)
    (stringBuffer.append self.WITH_GRANT_OPTION)
    (setv sqlStatement (str stringBuffer))
    (self.sqlCommandLog.append sqlStatement)
    (self.sqlCommandLog.append self.commonSeps.NEW_LINE)
    (java_super_call (super) "executeSQLStatement" sqlStatement)
    (return True))
  (defn addDbUser_j3 [self #^ str db #^ str userName #^ str password]
    (try
      (self.addDbUser self.AT_LOCALHOST db userName password)
      (setv hostName (self.getHostName))
      (when (is-not hostName None)
        (self.addDbUser hostName db userName password))
      (return True)
      (except [e Exception]
        (self.logUtil.put (+ (if (is-not self.UNABLE_TO_CREATE_USER None) self.UNABLE_TO_CREATE_USER "null") (if (is-not userName None) userName "null")) self self.METHOD_ADD_USER e)
        (return False)))
    None)
  (defn addDbUser [self #* args]
    (setv implementation (__class__.__dict__.get (+ "addDbUser_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (addDbUser #* args))))
  (defn addDb [self #^ str db]
    (try
      (setv sqlStatement (+ (if (is-not self.sqlStrings.CREATE_DATABASE None) self.sqlStrings.CREATE_DATABASE "null") (if (is-not db None) db "null")))
      (self.sqlCommandLog.append sqlStatement)
      (self.sqlCommandLog.append self.commonSeps.NEW_LINE)
      (java_super_call (super) "executeSQLStatement" sqlStatement)
      (return True)
      (except [e Exception]
        (self.logUtil.put (+ (if (is-not self.UNABLE_TO_CREATE_DATABASE None) self.UNABLE_TO_CREATE_DATABASE "null") (if (is-not db None) db "null")) self self.METHOD_ADD_DB e)
        (return False)))
    None))

; from java.net.InetAddress import InetAddress
; from org.allbinary.business.init.db.DatabaseConnectionInfoInterface import DatabaseConnectionInfoInterface
; from org.allbinary.business.init.db.DbConnectionInfo import DbConnectionInfo
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings

