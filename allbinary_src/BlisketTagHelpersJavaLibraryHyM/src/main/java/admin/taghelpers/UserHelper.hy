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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import admin.taghelpers.Table [Table])
(defclass [java_inherited_overloads] UserHelper [Table]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "hashMap" None))
    (. (vars self) (setdefault "pageContext" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "path" None))
    (. (vars self) (setdefault "portion" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "path" (vars self))
      (setv self.path None))
    (when (not-in "portion" (vars self))
      (setv self.portion None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.hashMap hashMap)
    (setv self.pageContext pageContext)
    (setv self.request (pageContext.getRequest))
    (setv self.path (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null")))
    (setv self.portion (Portion hashMap))
    None)
  (defn delete [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.business.user.username.UserName [UserName])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv requestHashMap (. (RequestParams self.request) (toHashMap)))
      (setv userName (UserName requestHashMap))
      (. (UserEntityFactory.getInstance) (deleteWhere UserData.USERNAME (userName.get)))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Successfully Removed the user with ")
      (stringBuffer.append UserData.USERNAME)
      (stringBuffer.append "=")
      (stringBuffer.append (userName.get))
      (stringBuffer.append " from to the user table")
      (setv success (str stringBuffer))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return success)
      (except [e Exception]
        (setv error (+ "Failed to remove user with " (if (is-not UserData.USERNAME None) UserData.USERNAME "null") " from User table"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
        (return error)))
    None)
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.NewUserFactory [NewUserFactory])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv userInterface (NewUserFactory.getInstance self.request self.hashMap))
      (setv enable (self.hashMap.get (. (EntryData.getInstance) ENABLE)))
      (when (not (. (StringValidationUtil.getInstance) (isEmpty enable)))
        (userInterface.setEnable enable))
      (setv values (userInterface.toVector))
      (. (UserEntityFactory.getInstance) (insert values))
      (setv success "New User Successfully added to the Users Table")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "add()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add User")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "add()" e))
        (return error)))
    None)
  (defn update [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.NewUserFactory [NewUserFactory])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv user (NewUserFactory.getInstance self.request self.hashMap))
      (setv values (user.toHashMap))
      (. (UserEntityFactory.getInstance) (update (user.getUserName) values))
      (setv success "New User Successfully added to the Users Table")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "update()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add User")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None)
  (defn drop [self]
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (UserEntityFactory.getInstance) (dropTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (self.logUtil.putF success self self.commonStrings.DROP))
      (return success)
      (except [e Exception]
        (setv error "Failed to drop user table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.DROP e))
        (return error)))
    None)
  (defn create [self]
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (UserEntityFactory.getInstance) (createTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (self.logUtil.putF success self "create()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to create user table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "create()" e))
        (return error)))
    None)
  (defn restore [self]
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (restoreTable (UserEntityFactory.getInstance) self.portion)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "restore()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to restore backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "restore()" e))
        (return error)))
    None)
  (defn backup [self]
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (backupTable (UserEntityFactory.getInstance))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
        (self.logUtil.putF success self "backup()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to make backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.business.user.NewUserFactory import NewUserFactory
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.username.UserName import UserName
; from org.allbinary.data.tables.user.UserEntityFactory import UserEntityFactory
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlTableUtil import AbSqlTableUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

