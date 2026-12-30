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
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import admin.taghelpers.ModifyTable [ModifyTable])
(defclass [java_inherited_overloads] CategoryRequestHelper [ModifyTable]
  (setv #^ str categoryRequest None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "pageContext" None))
    (. (vars self) (setdefault "hashMap" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "categoryLoaderInterface" None))
    (. (vars self) (setdefault "categoryInterface" None))
    (. (vars self) (setdefault "childCategoryInterface" None))
    (. (vars self) (setdefault "transformInfoInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "categoryLoaderInterface" (vars self))
      (setv self.categoryLoaderInterface None))
    (when (not-in "categoryInterface" (vars self))
      (setv self.categoryInterface None))
    (when (not-in "childCategoryInterface" (vars self))
      (setv self.childCategoryInterface None))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (try
      (setv self.request (pageContext.getRequest))
      (setv self.pageContext pageContext)
      (setv self.hashMap hashMap)
      (self.getXmlData)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "CategoryRequestHelper()" e))))
    None)
  (defn getXmlData [self]
    (import java.util.Map [Map])
    (import java.util.Set [Set])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.store.StoreCategoryFactory [StoreCategoryFactory])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv map (self.request.getParameterMap))
      (setv categoryData (CategoryData.getInstance))
      (setv keys (map.keySet))
      (setv keyArray (keys.toArray))
      (setv size (len keyArray))
      (when (> size 0)
        (setv xmlRequest (get keyArray 0))
        (setv index 1)
        (while (and (< index size) (not (xmlRequest.startswith CategoryRequestHelper.categoryRequest)))
          (setv xmlRequest (get keyArray index))
          (when (xmlRequest.startswith CategoryRequestHelper.categoryRequest)
            (break)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
          (self.logUtil.putF xmlRequest self "getXmlData()"))
        (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) xmlRequest))
        (setv requestNode (DomSearchHelper.getNode categoryData.REQUEST (document.getChildNodes)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
          (self.logUtil.putF (XmlDocumentHelper.toString document) self "getXmlData()"))
        (self.setCategoryLoader requestNode)
        (setv parentCategoryNode (DomSearchHelper.getNode categoryData.PARENT (requestNode.getChildNodes)))
        (setv categoryNode (DomSearchHelper.getNode categoryData.NAME (parentCategoryNode.getChildNodes)))
        (setv self.categoryInterface (. (StoreCategoryFactory self.transformInfoInterface) (getRootInstanceFromNode categoryNode)))
        (setv self.categoryInterface (self.categoryLoaderInterface.get self.categoryInterface))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
          (self.categoryInterface.log)
          (self.logUtil.putF "Loaded Parent Category" self "getXmlData()"))
        (setv childCategoryNode (DomSearchHelper.getNodeNoThrow categoryData.NAME (requestNode.getChildNodes)))
        (if (is-not childCategoryNode None)
          (do
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
              (self.logUtil.putF "Loading Child Category" self "getXmlData()"))
            (setv self.childCategoryInterface (. (StoreCategoryFactory self.transformInfoInterface) (getInstance childCategoryNode)))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
              (self.childCategoryInterface.log)
              (self.logUtil.putF "Loaded Child Category" self "getXmlData()")))
          (setv self.childCategoryInterface self.categoryInterface)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getXmlData()" e))))
    None)
  (defn setCategoryLoader [self #^ Node requestNode]
    (import org.allbinary.business.category.store.StoreCategoryFactory [StoreCategoryFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.data.tree.category.CategoryLoaderFactory [CategoryLoaderFactory])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.visual.transform.info.TransformInfoBasic [TransformInfoBasic])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Node [Node])
    (setv storeNameNode (DomSearchHelper.getNode (. (StoreFrontData.getInstance) NAME) (requestNode.getChildNodes)))
    (when (is-not storeNameNode None)
      (setv storeName (DomNodeHelper.getTextNodeValue storeNameNode))
      (if (is-not storeName None)
        (do
          (setv storeFrontInterface (StoreFrontFactory.getInstance storeName))
          (setv self.transformInfoInterface (TransformInfoBasic storeFrontInterface self.hashMap self.pageContext))
          (when (is self.transformInfoInterface None)
            (raise (Exception "TransformInfo null")))
          (setv storeCategoryFactory (StoreCategoryFactory self.transformInfoInterface))
          (setv self.categoryLoaderInterface (CategoryLoaderFactory.getInstance storeCategoryFactory)))
        (raise (Exception (+ "Store Name Error: " (if (is-not storeName None) storeName "null"))))))
    None)
  (defn insert [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Added the following to the Category table")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF "inserting" self "insert()"))
      (self.categoryLoaderInterface.insert self.categoryInterface self.childCategoryInterface)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "insert()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add item to Category")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "insert()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (+ "Successfully Removed " (if (is-not (setx _js (. (CategoryData.getInstance) NAME)) None) _js "null") "=" (java_str (self.childCategoryInterface.getPath))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF "Deleting" self "delete()"))
      (self.categoryLoaderInterface.delete self.categoryInterface self.childCategoryInterface)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return success)
      (except [e Exception]
        (try
          (setv error (+ "Failed to remove category: " (java_str (self.childCategoryInterface.getPath))))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
            (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
          (return error)
          (except [e2 Exception]
            (setv error "Failed to remove category and show the path of the failed category")
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
              (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e2))
            (return error)))))
    None)
  (defn viewCategory [self]
    (import org.allbinary.business.category.CategoryComponent [CategoryComponent])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv document (. (CategoryComponent self.childCategoryInterface) (toXmlDoc)))
      (setv xmlString (XmlDocumentHelper.toString document))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF xmlString self "viewCategory()"))
      (return xmlString)
      (except [e Exception]
        (setv error "Failed to get Category")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "viewCategory()" e))
        (return error)))
    None)
  (defn viewCategories [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (. (StringUtil.getInstance) EMPTY_STRING))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "viewCategories()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to view Categories table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "viewCategories()" e))
        (return error)))
    None)
  (defn update [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "New Item Successfully added")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "update()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add Item")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from java.util.Map import Map
; from java.util.Set import Set
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.category.CategoryComponent import CategoryComponent
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.business.category.store.StoreCategoryFactory import StoreCategoryFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.data.tree.category.CategoryLoaderFactory import CategoryLoaderFactory
; from org.allbinary.data.tree.category.CategoryLoaderInterface import CategoryLoaderInterface
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoBasic import TransformInfoBasic
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _CategoryRequestHelper_categoryRequest []
  (import org.allbinary.business.category.CategoryData [CategoryData])
  (import org.allbinary.logic.string.StringMaker [StringMaker])
  (return (str (. (StringMaker) (append "<") (append (. (CategoryData.getInstance) REQUEST)) (append ">")))))

(lazy_static CategoryRequestHelper "categoryRequest" _CategoryRequestHelper_categoryRequest)

