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
; package org.allbinary.business.user.commerce.inventory.order.status
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass OrderStatusEmail []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (when (not-in "orderHistory" (vars self))
      (setv self.orderHistory None))
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    (when (not-in "user" (vars self))
      (setv self.user None))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ OrderHistory orderHistory]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (setv self.orderHistory orderHistory)
    (setv storeName (orderHistory.getStoreName))
    (setv self.storeFrontInterface (StoreFrontFactory.getInstance storeName))
    (setv self.user (. (UserEntityFactory.getInstance) (getUser (orderHistory.getUserName))))
    None)
  (defn process [self]
    (self.notifyStoreAdmin)
    (self.notifyUser)
    None)
  (defn notifyStoreAdmin [self]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons [AdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons [StoreAdminUserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.AdminEmailInfo [AdminEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (import org.allbinary.logic.communication.smtp.info.StoreEmailInfo [StoreEmailInfo])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
        (self.logUtil.putF "Order Email" self "emailStoreAdmin"))
      (setv adminEmailSubject (+ "Order " (if (is-not (setx _js (self.orderHistory.getStatus)) None) _js "null") " Attempt"))
      (setv adminEmailTextBody (+ "Order attempt: " (if (is-not (setx _js (self.orderHistory.getId)) None) _js "null") " Preprocessing by: " (if (is-not (setx _js (self.user.getUserName)) None) _js "null")))
      (setv adminBasicEmailInfo (AdminEmailInfo adminEmailSubject adminEmailTextBody))
      (setv storeAdminBasicEmailInfo (StoreEmailInfo self.storeFrontInterface adminEmailSubject adminEmailTextBody))
      (setv storeAdminEmailInfo (EmailInfo storeAdminBasicEmailInfo))
      (setv adminEmailInfo (EmailInfo adminBasicEmailInfo))
      (setv userEmailEventNameData (UserEmailEventNameData.getInstance (self.orderHistory.getStatus)))
      (setv adminUserEmailEventHandler (. (AdminUserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation userEmailEventNameData)))
      (setv storeAdminUserEmailEventHandler (. (StoreAdminUserEmailEventHandlerSingletons.getInstance) (getInstance userEmailEventNameData self.abeClientInformation self.storeFrontInterface)))
      (storeAdminUserEmailEventHandler.receiveEmailInfo userEmailEventNameData storeAdminEmailInfo)
      (adminUserEmailEventHandler.receiveEmailInfo userEmailEventNameData adminEmailInfo)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "emailAdmin" e))))
    None)
  (defn notifyUser [self]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler [UserEmailEventHandler])
    (import org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons [UserEmailEventHandlerSingletons])
    (import org.allbinary.logic.communication.smtp.info.BasicEmailInfo [BasicEmailInfo])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (import org.allbinary.logic.communication.smtp.info.StoreEmailInfo [StoreEmailInfo])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
        (self.logUtil.putF "Email User" self "notifyUser()"))
      (setv subject (+ "Order " (if (is-not (setx _js (self.orderHistory.getStatus)) None) _js "null") " Attempt"))
      (setv textBody (+ "Order attempt: " (if (is-not (setx _js (self.orderHistory.getId)) None) _js "null") " Preprocessing by: " (if (is-not (setx _js (self.user.getUserName)) None) _js "null")))
      (setv basicEmailInfo (StoreEmailInfo self.storeFrontInterface subject textBody))
      (setv emailInfo (EmailInfo basicEmailInfo))
      (setv userEmailEventNameData (UserEmailEventNameData.getInstance (self.orderHistory.getStatus)))
      (setv userEmailEventHandler (. (UserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation userEmailEventNameData self.user)))
      (userEmailEventHandler.receiveEmailInfo userEmailEventNameData emailInfo)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "notifyUser" e))
        (raise e)))
    None))

; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.data.tables.user.UserEntityFactory import UserEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler import UserEmailEventHandler
; from org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons import AdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons import StoreAdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons import UserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.info.AdminEmailInfo import AdminEmailInfo
; from org.allbinary.logic.communication.smtp.info.BasicEmailInfo import BasicEmailInfo
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.allbinary.logic.communication.smtp.info.StoreEmailInfo import StoreEmailInfo
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

