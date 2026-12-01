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
; package org.allbinary.logic.control.search
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.business.context.AbContext [AbContext])
(defclass [java_inherited_overloads] SearchRequest [AbContext]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "xslFile" None))
    (. (vars self) (setdefault "pageName" None))
    (. (vars self) (setdefault "contentType" None))
    (. (vars self) (setdefault "searchParams" None))
    (. (vars self) (setdefault "storeFront" None))
    None)
  (defn _init_fields [self]
    (when (not-in "xslFile" (vars self))
      (setv self.xslFile None))
    (when (not-in "pageName" (vars self))
      (setv self.pageName None))
    (when (not-in "contentType" (vars self))
      (setv self.contentType None))
    (when (not-in "searchParams" (vars self))
      (setv self.searchParams None))
    (when (not-in "storeFront" (vars self))
      (setv self.storeFront None))
    None)
  (defn __init__ [self storeFront searchParams xslFile contentType propertiesHashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (. (super) (__init__ propertiesHashMap pageContext))
    (__class__._init_fields self)
    (setv self.storeFront storeFront)
    (setv self.searchParams searchParams)
    (setv self.xslFile xslFile)
    (setv self.pageName self.pageName)
    (setv self.contentType contentType)
    None)
  (defn setStoreFront [self storeFront]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (setv self.storeFront storeFront)
    None)
  (defn setParams [self searchParams]
    (setv self.searchParams searchParams)
    None)
  (defn setXslFile [self value]
    (setv self.xslFile value)
    None)
  (defn setFileBaseName [self value]
    (setv self.pageName value)
    None)
  (defn setContentType [self value]
    (setv self.contentType value)
    None)
  (defn getStoreFront [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (return self.storeFront))
  (defn getParams [self]
    (return self.searchParams))
  (defn getXslFile [self]
    (return self.xslFile))
  (defn getFileBaseName [self]
    (return self.pageName))
  (defn getContentType [self]
    (return self.contentType))
  (defn getFileBaseNameNode [self document]
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return (ModDomHelper.createNameValueNodes document SearchData.FILENAME (self.getFileBaseName)))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

