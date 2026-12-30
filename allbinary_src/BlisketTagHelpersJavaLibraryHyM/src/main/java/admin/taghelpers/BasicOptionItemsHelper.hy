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
(import admin.taghelpers.BasicTable [BasicTable])
(defclass [java_inherited_overloads] BasicOptionItemsHelper [BasicTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "portion" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "portion" (vars self))
      (setv self.portion None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.installer.Portion [Portion])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.portion (Portion hashMap))
    None)
  (defn create [self]
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory [BasicOptionItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (BasicOptionItemsEntityFactory.getInstance) (getBasicOptionItemsEntityInstance) (createTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "create()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to create table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "create()" e))
        (return error)))
    None)
  (defn drop [self]
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory [BasicOptionItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (BasicOptionItemsEntityFactory.getInstance) (getBasicOptionItemsEntityInstance) (dropTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self self.commonStrings.DROP))
      (return success)
      (except [e Exception]
        (setv error "Failed to drop pricing tables")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.DROP e))
        (return error)))
    None)
  (defn restore [self]
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntity [BasicOptionItemsEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory [BasicOptionItemsEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv basicOptionItemsEntity (. (BasicOptionItemsEntityFactory.getInstance) (getBasicOptionItemsEntityInstance)))
      (setv result (. (AbSqlTableUtil.getInstance) (restoreTable basicOptionItemsEntity self.portion)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "restore()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to restore backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "restore()" e))
        (return error)))
    None)
  (defn backup [self]
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory [BasicOptionItemsEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (backupTable (. (BasicOptionItemsEntityFactory.getInstance) (getBasicOptionItemsEntityInstance)))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "backup()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to make backup")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntity import BasicOptionItemsEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory import BasicOptionItemsEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlTableUtil import AbSqlTableUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

