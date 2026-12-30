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
; package org.allbinary.logic.visual.transform.data
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument [TransformHttpRequestDocument])
(defclass [java_inherited_overloads] TransformStoreDocument [TransformHttpRequestDocument]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self #^ PageContext pageContext #^ WeblisketSession weblisketSession]
    (__class__._java_defaults self)
    (import org.allbinary.business.context.modules.storefront.StoreFrontViewFactory [StoreFrontViewFactory])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ pageContext weblisketSession))
    (__class__._init_fields self)
    (try
      (setv storeName (weblisketSession.getStoreName))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Using Session StoreName: " (if (is-not storeName None) storeName "null")) self self.commonStrings.CONSTRUCTOR))
      (. (self.getBaseNode) (appendChild (. (StoreFrontViewFactory.getInstance storeName) (toXmlNode (self.getDoc)))))
      (. (self.getBaseNode) (appendChild (. (RequestParams (pageContext.getRequest)) (toXmlNode (self.getDoc)))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e))
        (raise e)))
    None)
  (defn _constructor1 [self #^ SearchRequest searchRequest]
    (__class__._java_defaults self)
    (import org.allbinary.business.context.modules.storefront.StoreFrontViewFactory [StoreFrontViewFactory])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ searchRequest))
    (__class__._init_fields self)
    (try
      (. (self.getBaseNode) (appendChild (. (StoreFrontViewFactory.getInstance (. (searchRequest.getStoreFront) (getName))) (toXmlNode (self.getDoc)))))
      (. (self.getBaseNode) (appendChild (. (searchRequest.getParams) (getParamsNode (self.getDoc)))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e))
        (raise e)))
    None))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontViewFactory import StoreFrontViewFactory
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

