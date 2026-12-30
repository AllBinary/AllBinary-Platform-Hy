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
(import admin.taghelpers.BasicTable [BasicTable])
(defclass [java_inherited_overloads] QuoteHelper [BasicTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "storeFrontInterface" None))
    (. (vars self) (setdefault "portion" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    (when (not-in "portion" (vars self))
      (setv self.portion None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFront [StoreFront])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv storeName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (if (is-not storeName None)
      (setv self.storeFrontInterface (StoreFrontFactory.getInstance storeName))
      (setv self.storeFrontInterface (StoreFront)))
    (setv self.weblisketSession (WeblisketSession hashMap pageContext))
    (setv self.portion (Portion hashMap))
    None)
  (defn emailUser [self #^ QuoteRequest quoteRequest]
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.business.user.quoterequest.QuoteRequest [QuoteRequest])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons [UserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (import org.allbinary.logic.communication.smtp.info.StoreEmailInfo [StoreEmailInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv user (. (UserEntityFactory.getInstance) (getUser (quoteRequest.getUserName))))
    (setv userEmailSubject "Quote Request Receipt")
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "This is just a verification email. ")
    (stringBuffer.append "We usually respond to quote request within 24 hours.")
    (stringBuffer.append "\n\nThank You For Your Business.")
    (setv userEmailTextBody (str stringBuffer))
    (setv basicEmailInfo (StoreEmailInfo self.storeFrontInterface userEmailSubject userEmailTextBody))
    (setv emailInfo (EmailInfo basicEmailInfo))
    (setv userEmailEventHandler (. (UserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation UserEmailEventNameData.QUOTEREQUEST user)))
    (userEmailEventHandler.receiveEmailInfo UserEmailEventNameData.QUOTEREQUEST emailInfo)
    None)
  (defn emailAdmins [self #^ QuoteRequest quoteRequest]
    (import org.allbinary.business.user.quoterequest.QuoteRequest [QuoteRequest])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons [AdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons [StoreAdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (import org.allbinary.logic.communication.smtp.info.StoreEmailInfo [StoreEmailInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv adminEmailSubject "Quote Request")
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "\nUserName: ")
    (stringBuffer.append (quoteRequest.getUserName))
    (stringBuffer.append "\nProject Info: \n")
    (stringBuffer.append (quoteRequest.getProjectInfo))
    (stringBuffer.append "\nUser Comments: \n")
    (stringBuffer.append (quoteRequest.getUserComments))
    (stringBuffer.append "\nBudget: \n")
    (stringBuffer.append (quoteRequest.getBudget))
    (stringBuffer.append "\nTime Frame: \n")
    (stringBuffer.append (quoteRequest.getTimeFrame))
    (stringBuffer.append "\nComments: \n")
    (stringBuffer.append (quoteRequest.getComments))
    (setv adminEmailTextBody (str stringBuffer))
    (setv basicEmailInfo (StoreEmailInfo self.storeFrontInterface adminEmailSubject adminEmailTextBody))
    (setv emailInfo (EmailInfo basicEmailInfo))
    (setv storeAdminUserEmailEventHandler (. (AdminUserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation UserEmailEventNameData.QUOTEREQUEST)))
    (setv adminUserEmailEventHandler (. (StoreAdminUserEmailEventHandlerSingletons.getInstance) (getInstance UserEmailEventNameData.QUOTEREQUEST self.abeClientInformation self.storeFrontInterface)))
    (storeAdminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.QUOTEREQUEST emailInfo)
    (adminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.QUOTEREQUEST emailInfo)
    None)
  (defn email [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.quoterequest.QuoteRequest [QuoteRequest])
    (import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity [QuoteRequestEntity])
    (import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory [QuoteRequestEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv quoteRequestEntity (. (QuoteRequestEntityFactory.getInstance) (getQuoteRequestEntityInstance)))
      (setv userName (self.weblisketSession.getUserName))
      (setv vector (quoteRequestEntity.getIds userName))
      (setv id 0)
      (setv size (vector.size))
      (for [index (range 0 size)]
        (setv nextId (int (vector.get index)))
        (when (< id nextId)
          (setv id nextId)))
      (setv quoteRequest (quoteRequestEntity.get userName id))
      (if (is-not quoteRequest None)
        (do
          (self.emailUser quoteRequest)
          (self.emailAdmins quoteRequest)
          (return "Thank You For Your Business.<p/>"))
        (raise (Exception "No Quote Request")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "email" e))
        (return "Thank You For Your Business.<p>")))
    None)
  (defn drop [self]
    (import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory [QuoteRequestEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (QuoteRequestEntityFactory.getInstance) (getQuoteRequestEntityInstance) (dropTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self self.commonStrings.DROP))
      (return success)
      (except [e Exception]
        (setv error "Failed to drop QuoteRequest table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.DROP e))
        (return error)))
    None)
  (defn create [self]
    (import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory [QuoteRequestEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (QuoteRequestEntityFactory.getInstance) (getQuoteRequestEntityInstance) (createTable)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "create()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to create new QuoteRequest table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "create()" e))
        (return error)))
    None)
  (defn restore [self]
    (import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory [QuoteRequestEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (restoreTable (. (QuoteRequestEntityFactory.getInstance) (getQuoteRequestEntityInstance)) self.portion)))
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
    (import org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory [QuoteRequestEntityFactory])
    (import org.allbinary.logic.communication.sql.AbSqlTableUtil [AbSqlTableUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Restore Successful")
      (setv result (. (AbSqlTableUtil.getInstance) (backupTable (. (QuoteRequestEntityFactory.getInstance) (getQuoteRequestEntityInstance)))))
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
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFront import StoreFront
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.quoterequest.QuoteRequest import QuoteRequest
; from org.allbinary.data.tables.user.UserEntityFactory import UserEntityFactory
; from org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity import QuoteRequestEntity
; from org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory import QuoteRequestEntityFactory
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler import UserEmailEventHandler
; from org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons import AdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons import StoreAdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons import UserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.info.BasicEmailInfo import BasicEmailInfo
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.allbinary.logic.communication.smtp.info.StoreEmailInfo import StoreEmailInfo
; from org.allbinary.logic.communication.sql.AbSqlTableUtil import AbSqlTableUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

