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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import admin.taghelpers.ModifyTable [ModifyTable])
(defclass [java_inherited_overloads] StoreFrontsRequestHelper [ModifyTable]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "pageContext" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "storeName" None))
    (. (vars self) (setdefault "modifyingStoreFrontInterface" None))
    (. (vars self) (setdefault "portion" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "modifyingStoreFrontInterface" (vars self))
      (setv self.modifyingStoreFrontInterface None))
    (when (not-in "portion" (vars self))
      (setv self.portion None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.pageContext pageContext)
    (setv self.request (pageContext.getRequest))
    (setv self.weblisketSession (WeblisketSession hashMap pageContext))
    (setv self.portion (Portion hashMap))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import org.allbinary.business.context.modules.storefront.StoreFront [StoreFront])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (setv self.storeName (self.weblisketSession.getStoreName))
    (setv self.modifyingStoreFrontInterface (StoreFront self.request))
    None)
  (defn update [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Updated Successfully")
      (setv hashMapData (self.modifyingStoreFrontInterface.toHashMap))
      (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance) (update hashMapData))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "update()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to update storefronts table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None)
  (defn sendStoreCreatedEmails [self]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons [AdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons [StoreAdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.AdminEmailInfo [AdminEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (import org.allbinary.logic.communication.smtp.info.StoreEmailInfo [StoreEmailInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv storeManagerEmailSubject (+ "Store Manager Nofification For Store: " (if (is-not (setx _js (self.modifyingStoreFrontInterface.getName)) None) _js "null")))
    (setv adminEmailSubject (+ "Admin Notification For Store: " (if (is-not (setx _js (self.modifyingStoreFrontInterface.getName)) None) _js "null")))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Store Created: ")
    (stringBuffer.append (self.modifyingStoreFrontInterface.getName))
    (stringBuffer.append "\n\n")
    (stringBuffer.append "Click here for the Admin Interface:\n")
    (stringBuffer.append (self.modifyingStoreFrontInterface.getCurrentHomeHostName))
    (stringBuffer.append "/admin/login.jsp\n\n")
    (stringBuffer.append "Goto Your Store:\n")
    (stringBuffer.append (self.modifyingStoreFrontInterface.getCurrentHomeHostName))
    (stringBuffer.append (self.modifyingStoreFrontInterface.getName))
    (stringBuffer.append "/index.jsp")
    (stringBuffer.append "\n\n")
    (stringBuffer.append "UserName: ")
    (stringBuffer.append (self.weblisketSession.getUserName))
    (setv adminEmailTextBody (str stringBuffer))
    (setv adminBasicEmailInfo (AdminEmailInfo adminEmailSubject adminEmailTextBody))
    (setv storeAdminBasicEmailInfo (StoreEmailInfo self.modifyingStoreFrontInterface storeManagerEmailSubject adminEmailTextBody))
    (setv storeAdminEmailInfo (EmailInfo storeAdminBasicEmailInfo))
    (setv adminEmailInfo (EmailInfo adminBasicEmailInfo))
    (setv adminUserEmailEventHandler (. (AdminUserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation UserEmailEventNameData.STORECREATED)))
    (setv storeAdminUserEmailEventHandler (. (StoreAdminUserEmailEventHandlerSingletons.getInstance) (getInstance UserEmailEventNameData.STORECREATED self.abeClientInformation self.modifyingStoreFrontInterface)))
    (storeAdminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.STORECREATED storeAdminEmailInfo)
    (adminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.STORECREATED adminEmailInfo)
    None)
  (defn install [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Intall StoreFront Successfully: ")
        (stringBuffer.appendint (int (self.portion.getCurrent)))
        (stringBuffer.append " of ")
        (stringBuffer.appendint (int (self.portion.getTotal)))
        (setv success (str stringBuffer))
        (self.modifyingStoreFrontInterface.install (int (self.portion.getCurrent)) (int (self.portion.getTotal)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
          (self.logUtil.putF success self "install()"))
        (return success)
        (except [e Exception]
          (setv error "Failed to Install storefront")
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
            (self.logUtil.put self.commonStrings.EXCEPTION self "install()" e))
          (return error))))
    None)
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (setv success "Added Successfully")
        (setv values (self.modifyingStoreFrontInterface.toVector))
        (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance) (insert values))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
          (self.logUtil.putF success self "insert()"))
        (return success)
        (except [e Exception]
          (setv error "Failed to add storefront")
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
            (self.logUtil.put self.commonStrings.EXCEPTION self "insert()" e))
          (return error))))
    None)
  (defn delete [self]
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Delete Successfully")
      (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance) (delete self.storeName))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to delete storefronts table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFront import StoreFront
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory import StoreFrontsEntityFactory
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler import UserEmailEventHandler
; from org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons import AdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons import StoreAdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.info.AdminEmailInfo import AdminEmailInfo
; from org.allbinary.logic.communication.smtp.info.BasicEmailInfo import BasicEmailInfo
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.allbinary.logic.communication.smtp.info.StoreEmailInfo import StoreEmailInfo
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject

