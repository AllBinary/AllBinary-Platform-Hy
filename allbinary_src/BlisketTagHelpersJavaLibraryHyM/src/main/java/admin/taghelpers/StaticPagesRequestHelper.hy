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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.context.AbContext [AbContext])
(import admin.taghelpers.TagHelperInterface [TagHelperInterface])
(defclass [java_inherited_overloads] StaticPagesRequestHelper [#* (java_bases AbContext TagHelperInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "storeName" None))
    (. (vars self) (setdefault "searchParams" None))
    (. (vars self) (setdefault "xslFile" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "searchParams" (vars self))
      (setv self.searchParams None))
    (when (not-in "xslFile" (vars self))
      (setv self.xslFile None))
    None)
  (defn __init__ [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (. (super) (__init__ propertiesHashMap pageContext))
    (__class__._init_fields self)
    (setv self.request (pageContext.getRequest))
    (setv self.xslFile (propertiesHashMap.get (. (TransformInfoData.getInstance) TEMPLATEFILENAME)))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.control.search.SearchParams [SearchParams])
    (setv self.storeName (self.request.getParameter (. (StoreFrontData.getInstance) NAME)))
    (setv self.searchParams (SearchParams self.request))
    None)
  (defn email [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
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
        (self.logUtil.putF "Generated Static Pages Notification Email" self "email"))
      (setv storeFrontInterface (StoreFrontFactory.getInstance self.storeName))
      (setv adminEmailSubject "Generated Static Pages Email Notification")
      (setv adminEmailTextBody (+ "Generated static pages for store: " (if (is-not self.storeName None) self.storeName "null")))
      (setv adminBasicEmailInfo (AdminEmailInfo adminEmailSubject adminEmailTextBody))
      (setv storeAdminBasicEmailInfo (StoreEmailInfo storeFrontInterface adminEmailSubject adminEmailTextBody))
      (setv storeAdminEmailInfo (EmailInfo storeAdminBasicEmailInfo))
      (setv adminEmailInfo (EmailInfo adminBasicEmailInfo))
      (setv adminUserEmailEventHandler (. (AdminUserEmailEventHandlerSingletons.getInstance) (getInstance self.abeClientInformation UserEmailEventNameData.STOREGENERATINGSTATICPAGES)))
      (setv storeAdminUserEmailEventHandler (. (StoreAdminUserEmailEventHandlerSingletons.getInstance) (getInstance UserEmailEventNameData.STOREGENERATINGSTATICPAGES self.abeClientInformation storeFrontInterface)))
      (storeAdminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.STOREGENERATINGSTATICPAGES storeAdminEmailInfo)
      (adminUserEmailEventHandler.receiveEmailInfo UserEmailEventNameData.STOREGENERATINGSTATICPAGES adminEmailInfo)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "email" e))))
    None)
  (defn generateStaticPages [self]
    (import org.allbinary.logic.communication.http.AcceptableResponseGenerator [AcceptableResponseGenerator])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import views.admin.inventory.listings.ProductListingFactory [ProductListingFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv contentType (. (AcceptableResponseGenerator.getInstance) (get self.request)))
      (setv searchRequest (SearchRequest None self.searchParams self.xslFile contentType (self.getPropertiesHashMap) (self.getPageContext)))
      (setv success (. (ProductListingFactory.getInstance searchRequest) (generateAll self.storeName)))
      (self.email)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "generateStaticPages()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to generate staticpages table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "generateStaticPages()" e))
        (return error)))
    None)
  (defn makePublic [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv storeFrontInterface (StoreFrontFactory.getInstance self.storeName))
      (setv fromAbPath (AbPath (+ (if (is-not (setx _js (storeFrontInterface.getTestHtmlPath)) None) _js "null") (if (is-not (setx _js (storeFrontInterface.getStaticPath)) None) _js "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
      (setv toAbPath (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null") (if (is-not (setx _js (storeFrontInterface.getName)) None) _js "null") (if (is-not (setx _js (. (AbPathData.getInstance) SEPARATOR)) None) _js "null") (if (is-not (setx _js (storeFrontInterface.getStaticPath)) None) _js "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
      (. (FileUtil.getInstance) (copy fromAbPath toAbPath))
      (setv success "Made Public")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "makePublic()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to makePublic")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "makePublic()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.AcceptableResponseGenerator import AcceptableResponseGenerator
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler import UserEmailEventHandler
; from org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons import AdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons import StoreAdminUserEmailEventHandlerSingletons
; from org.allbinary.logic.communication.smtp.info.AdminEmailInfo import AdminEmailInfo
; from org.allbinary.logic.communication.smtp.info.BasicEmailInfo import BasicEmailInfo
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.allbinary.logic.communication.smtp.info.StoreEmailInfo import StoreEmailInfo
; from org.allbinary.logic.control.search.SearchParams import SearchParams
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from views.admin.inventory.listings.ProductListingFactory import ProductListingFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

