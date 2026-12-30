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
; package taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] InventoryHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "response" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "streetAddress" None))
    (. (vars self) (setdefault "id" None))
    (. (vars self) (setdefault "searchRequest" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "response" (vars self))
      (setv self.response None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "streetAddress" (vars self))
      (setv self.streetAddress None))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "searchRequest" (vars self))
      (setv self.searchRequest None))
    None)
  (defn __init__ [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.logic.communication.http.AcceptableResponseGenerator [AcceptableResponseGenerator])
    (import org.allbinary.logic.control.search.SearchParams [SearchParams])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.response (pageContext.getResponse))
    (setv self.request (pageContext.getRequest))
    (setv storeName (propertiesHashMap.get (. (StoreFrontData.getInstance) NAME)))
    (setv xslFile (propertiesHashMap.get (. (TransformInfoData.getInstance) TEMPLATEFILENAME)))
    (when (is-not storeName None)
      (setv storeFrontInterface (StoreFrontFactory.getInstance storeName))
      (setv contentType (. (AcceptableResponseGenerator.getInstance) (get self.request)))
      (setv searchParams (SearchParams self.request))
      (setv self.searchRequest (SearchRequest storeFrontInterface searchParams xslFile contentType propertiesHashMap pageContext)))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (setv self.id (self.request.getParameter self.basicItemData.ID))
    None)
  (defn viewSummary [self]
    (import views.admin.inventory.listings.InventoryViewFactory [InventoryViewFactory])
    (import views.admin.inventory.listings.InventoryViewSearchInterface [InventoryViewSearchInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv inventoryViewSearchInterface (InventoryViewFactory.getInstance self.searchRequest))
      (setv result (inventoryViewSearchInterface.getProduct self.id))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF "Successfull Inventory View Summary" self "viewSummary()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to View Summary")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "viewSummary()" e))
        (return (+ (if (is-not error None) error "null") "<br>" "Exception: " (java_str e) "<br>"))))
    None)
  (defn search [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import views.admin.inventory.listings.InventoryViewFactory [InventoryViewFactory])
    (import views.admin.inventory.listings.InventoryViewSearchInterface [InventoryViewSearchInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringUtil (StringUtil.getInstance))
      (setv keywords (. (self.searchRequest.getParams) (get) (get self.basicItemData.KEYWORDS)))
      (when (or (is keywords None) (= (java_compare_to keywords stringUtil.EMPTY_STRING) 0))
        (return "Please enter a keyword in the search field above the Search button."))
      (setv inventoryViewSearchInterface (InventoryViewFactory.getInstance self.searchRequest))
      (setv result (inventoryViewSearchInterface.searchSingleDynamicPage))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF "Successful Inventory Dynamic Search" self "searchSingleDynamicPage()"))
      (return result)
      (except [e Exception]
        (setv error "Failed to search Inventory by keyword")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "searchSingleDynamicPage()" e))
        (return (+ (if (is-not error None) error "null") "<br>" "Exception: " (java_str e) "<br>"))))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.http.HttpServletResponse import HttpServletResponse
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.logic.communication.http.AcceptableResponseGenerator import AcceptableResponseGenerator
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchParams import SearchParams
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from views.admin.inventory.listings.InventoryViewFactory import InventoryViewFactory
; from views.admin.inventory.listings.InventoryViewSearchInterface import InventoryViewSearchInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

