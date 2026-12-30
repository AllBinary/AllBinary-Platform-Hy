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
; package org.allbinary.data.tables.user.address
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.user.address.StreetAddressesEntityInterface [StreetAddressesEntityInterface])
(defclass [java_inherited_overloads] StreetAddressesEntity [#* (java_bases AbSqlBean StreetAddressesEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "userName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self #^ str userName]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (setv self.userName userName)
    None)
  (defn remove [self #^ int index]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
      (whereHashMap.put UserData.USERNAME self.userName)
      (whereHashMap.put StreetAddressData.ID (str index))
      (java_super_call (super) "deleteWhere" whereHashMap)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "remove"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "remove" e))))
    None)
  (defn add_j1 [self #^ StreetAddress address]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.data.tables.TableDataFactory [TableDataFactory])
    (self.add address (. (TableDataFactory.getInstance) INTEGER_MAX_VALUE_STRING))
    None)
  (defn add_j2 [self #^ StreetAddress address #^ str index]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv values (BasicArrayListD))
      (values.add index)
      (values.add self.userName)
      (values.add (. (StringUtil.getInstance) EMPTY_STRING))
      (values.add (address.getName))
      (values.add (address.getStreet))
      (values.add (address.getCity))
      (values.add (address.getState))
      (values.add (address.getCode))
      (values.add (address.getCountry))
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (values.add time)
      (java_super_call (super) "insert" values)
      (self.setDefault (self.getLastId))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "add"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "add" e))))
    None)
  (defn add [self #* args]
    (setv implementation (__class__.__dict__.get (+ "add_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (add #* args))))
  (defn update [self #^ StreetAddress address]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv addressHashMap (address.toHashMap))
      (setv whereKeyValuePairs (. (StdUtil.getInstance) (createHashMap)))
      (whereKeyValuePairs.put StreetAddressData.ID (address.getId))
      (whereKeyValuePairs.put UserData.USERNAME self.userName)
      (java_super_call (super) "updateWhere" whereKeyValuePairs addressHashMap)
      (self.setDefault (address.getId))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "update"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "add" e))))
    None)
  (defn getLastId [self]
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (return (java_super_call (super) "getLargestIntegerInColumnWhere" StreetAddressData.ID UserData.USERNAME self.userName)))
  (defn get_j0 [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv streetAddressVector (BasicArrayListD))
      (setv keyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (keyAndValue.put UserData.USERNAME self.userName)
      (setv addressList (java_super_call (super) "getRows" keyAndValue))
      (setv size (addressList.size))
      (for [index (range 0 size)]
        (setv addressHashMap (addressList.get index))
        (setv streetAddress (StreetAddress addressHashMap))
        (when (is-not streetAddress None)
          (streetAddressVector.add streetAddress)))
      (return streetAddressVector)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn get_j1 [self #^ int index]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv keyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (keyAndValue.put UserData.USERNAME self.userName)
      (keyAndValue.put StreetAddressData.ID (str index))
      (setv addressHashMap (java_super_call (super) "getRow" keyAndValue))
      (if (is-not addressHashMap None)
        (return (StreetAddress addressHashMap))
        (return None))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn get [self #* args]
    (setv implementation (__class__.__dict__.get (+ "get_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (get #* args))))
  (defn getDefault [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv addressHashMap (. (StdUtil.getInstance) (createHashMap)))
      (setv updateKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (updateKeyAndValue.put StreetAddressData.DEFAULT StreetAddressData.DEFAULT)
      (updateKeyAndValue.put UserData.USERNAME self.userName)
      (setv addressHashMap (java_super_call (super) "getRow" updateKeyAndValue))
      (if (is-not addressHashMap None)
        (do
          (setv streetAddress (StreetAddress addressHashMap))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF self.commonStrings.SUCCESS self "getDefault"))
          (return streetAddress))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF "No Default Address Found" self "getDefault"))
          (return None)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "getDefault" e))
        (return None)))
    None)
  (defn setDefault [self #^ str value]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv updateKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (setv whereKeyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (whereKeyAndValue.put UserData.USERNAME self.userName)
      (setv streetAddress (self.getDefault))
      (when (is-not streetAddress None)
        (updateKeyAndValue.put StreetAddressData.DEFAULT (. (StringUtil.getInstance) EMPTY_STRING))
        (whereKeyAndValue.put StreetAddressData.ID (streetAddress.getId))
        (java_super_call (super) "updateWhere" whereKeyAndValue updateKeyAndValue))
      (whereKeyAndValue.put StreetAddressData.ID value)
      (updateKeyAndValue.put StreetAddressData.DEFAULT StreetAddressData.DEFAULT)
      (java_super_call (super) "updateWhere" whereKeyAndValue updateKeyAndValue)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self "setDefault"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "setShippingAddress" e))))
    None)
  (defn getUserName [self]
    (return self.userName))
  (defn createTableStatement [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append (self.getTableName)) (append self.sqlStrings.START) (append StreetAddressData.ID) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL) (append UserData.USERNAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append StreetAddressData.DEFAULT) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append StreetAddressData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append StreetAddressData.STREET) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append StreetAddressData.CITY) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append StreetAddressData.STATE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append StreetAddressData.CODE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append StreetAddressData.COUNTRY) (append self.sqlTypeStrings.MAX_CHAR_COLUMN) (append (. (EntryData.getInstance) TIMECREATED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append StreetAddressData.ID) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn drop [self]
    (return (java_super_call (super) "dropTable")))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.address.StreetAddressData import StreetAddressData
; from org.allbinary.data.tables.TableDataFactory import TableDataFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

