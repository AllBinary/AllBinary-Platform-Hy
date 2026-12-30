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
; package org.allbinary.data.tables.user
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.UserEntityInterface [UserEntityInterface])
(defclass [java_inherited_overloads] UserEntity [#* (java_bases AbSqlBean UserEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName_pUserEntity" None))
    (. (vars self) (setdefault "COMMAND_SUCCESS_FOR_USER" None))
    (. (vars self) (setdefault "PASSWORD_LABEL" None))
    (. (vars self) (setdefault "EQUALS" None))
    (. (vars self) (setdefault "COMMAND_SUCCESS_BUT_LOGIN_FAILED" None))
    (. (vars self) (setdefault "INVALID_PASSWORD_LABEL" None))
    (. (vars self) (setdefault "NOT_EQUAL" None))
    (. (vars self) (setdefault "END_QUOTES" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName_pUserEntity "user")
    (setv self.COMMAND_SUCCESS_FOR_USER "Command Success for user: ")
    (setv self.PASSWORD_LABEL " Password: ")
    (setv self.EQUALS "==")
    (setv self.COMMAND_SUCCESS_BUT_LOGIN_FAILED "Command Success but login failed for user: ")
    (setv self.INVALID_PASSWORD_LABEL " Password: \n\"")
    (setv self.NOT_EQUAL "\"!=\"")
    (setv self.END_QUOTES (. (CommonSeps.getInstance) QUOTE))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName_pUserEntity)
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
  (defn getAdministrators [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (return (self.getUsersWithRole (. (UserRoleFactory.getInstance) ADMINISTRATOR))))
  (defn getStoreManagers [self #^ StoreFrontInterface storeFrontInterface]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.modules.User [User])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (setv usersVector (BasicArrayListD))
    (keysAndValues.put UserRoleData.NAME (str (. (UserRoleFactory.getInstance) STOREMANAGER)))
    (keysAndValues.put UserData.PERMISSIONS (storeFrontInterface.getName))
    (setv usersHashMapVector (java_super_call (super) "getRows" keysAndValues))
    (setv size (usersHashMapVector.size))
    (for [i (range 0 size)]
      (setv userHashMap (usersHashMapVector.get i))
      (when (is-not userHashMap None)
        (usersVector.add (User userHashMap))))
    (return usersVector))
  (defn getCustomers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (return (self.getUsersWithRole (. (UserRoleFactory.getInstance) CUSTOMER))))
  (defn getUsersWithRole [self #^ UserRole userRole]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.modules.User [User])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (setv usersVector (BasicArrayListD))
    (keysAndValues.put UserRoleData.NAME (str userRole))
    (setv usersHashMapVector (java_super_call (super) "getRows" keysAndValues))
    (setv size (usersHashMapVector.size))
    (for [index (range 0 size)]
      (setv userHashMap (usersHashMapVector.get index))
      (when (is-not userHashMap None)
        (usersVector.add (User userHashMap))))
    (return usersVector))
  (defn getUsers [self #^ StoreFrontInterface storeFrontInterface]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.modules.User [User])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (setv usersVector (BasicArrayListD))
    (keysAndValues.put (. (StoreFrontData.getInstance) NAME) (storeFrontInterface.getName))
    (setv usersHashMapVector (java_super_call (super) "getRows" keysAndValues))
    (setv size (usersHashMapVector.size))
    (for [index (range 0 size)]
      (setv userHashMap (usersHashMapVector.get index))
      (when (is-not userHashMap None)
        (usersVector.add (User userHashMap))))
    (return usersVector))
  (defn getUser [self #^ str userName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.CreateUserFactory [CreateUserFactory])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv row (. (StdUtil.getInstance) (createHashMap)))
    (row.put UserData.USERNAME userName)
    (setv userHashMap (java_super_call (super) "getRow" row))
    (if (is-not userHashMap None)
      (return (CreateUserFactory.getInstance userHashMap))
      (return None))
    None)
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
  (defn login [self #^ str userName #^ str password]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.control.crypt.SuperCrypt [SuperCrypt])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv isUserNameAndPasswordCorrect 0)
      (setv result (java_super_call (super) "getField" UserData.USERNAME userName UserData.PASSWORD))
      (setv encryption (java_super_call (super) "getField" UserData.USERNAME userName (. (EntryData.getInstance) ENCRYPTION)))
      (if (and (is-not encryption None) (!= (java_compare_to encryption self.stringUtil.EMPTY_STRING) 0))
        (setv isUserNameAndPasswordCorrect (java_compare_to result (. (SuperCrypt (int (int encryption))) (encrypt password))))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF (+ "Command Success but login failed for user: " (if (is-not userName None) userName "null") " because user did not exist") self "login"))
          (return GLOBALS2.LOGINFAILED)))
      (if (= isUserNameAndPasswordCorrect 0)
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append self.COMMAND_SUCCESS_FOR_USER)
            (stringBuffer.append userName)
            (stringBuffer.append self.PASSWORD_LABEL)
            (stringBuffer.append password)
            (stringBuffer.append self.EQUALS)
            (stringBuffer.append result)
            (self.logUtil.putF (str stringBuffer) self "login"))
          (return GLOBALS2.LOGINSUCCESS))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append self.COMMAND_SUCCESS_BUT_LOGIN_FAILED)
            (stringBuffer.append userName)
            (stringBuffer.append self.INVALID_PASSWORD_LABEL)
            (stringBuffer.append (. (SuperCrypt (int (int encryption))) (encrypt password)))
            (stringBuffer.append self.NOT_EQUAL)
            (stringBuffer.append result)
            (stringBuffer.append self.END_QUOTES)
            (self.logUtil.putF (str stringBuffer) self "login"))
          (return GLOBALS2.LOGINFAILED)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "login" e))
        (return "Error")))
    None)
  (defn update [self #^ str userName #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (java_super_call (super) "updateWhere" UserData.USERNAME userName updatedValues)
    None)
  (defn dropTables [self]
    (return (java_super_call (super) "dropTable")))
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv entryData (EntryData.getInstance))
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.tableName_pUserEntity) (append self.sqlStrings.START) (append UserData.USERNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append UserData.PREFIXNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.FIRSTNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.LASTNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.MIDDLENAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.SUFFIXNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.COMPANY) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.POSITIONATCOMPANY) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.MAINEMAIL) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append UserData.SECONDARYEMAIL) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.HOMEPHONE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.CELLPHONE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.WORKPHONE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.OTHERCONTACT) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.ELECTRONICDEVICE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.FAX) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserRoleData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append UserData.CONFIGURATION) (append self.sqlTypeStrings.BLOB_NOT_NULL) (append UserData.PERMISSIONS) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append entryData.ENCRYPTION) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append UserData.SECRET) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append UserData.PASSWORD) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append entryData.ENABLE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append entryData.TIMECREATED) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append entryData.LASTMODIFIED) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append UserData.USERNAME) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.business.user.CreateUserFactory import CreateUserFactory
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.modules.User import User
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.business.user.role.UserRoleData import UserRoleData
; from org.allbinary.business.user.role.UserRoleFactory import UserRoleFactory
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.SuperCrypt import SuperCrypt
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

