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
; package org.allbinary.business.category.properties.root.store
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
(import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface [RootCategoryPropertiesInterface])
(defclass RootStoreCategoryProperties [#* (java_bases RootCategoryPropertiesInterface CategoryPropertiesInterface)]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.pathData (AbPathData.getInstance))
    (when (not-in "fileAbPath" (vars self))
      (setv self.fileAbPath None))
    (when (not-in "abPath" (vars self))
      (setv self.abPath None))
    (when (not-in "category" (vars self))
      (setv self.category None))
    (when (not-in "isRealRoot_field" (vars self))
      (setv self.isRealRoot_field False))
    (when (not-in "webAppAbPath" (vars self))
      (setv self.webAppAbPath None))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (cond
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbPath")))))
        (__class__._constructor2_1 self #* args)
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "Node")))))
        (__class__._constructor2_2 self #* args)
      True
        (__class__._constructor2_3 self #* args))
    None)
  (defn _constructor1 [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.abPath (AbPath.createAbPath))
    (setv self.category (. (CategoryData.getInstance) ROOTCATEGORY))
    (setv self.isRealRoot_field True)
    (self.initPath)
    (self.log)
    None)
  (defn _constructor2_1 [self #^ TransformInfoInterface transformInfoInterface #^ AbPath categoryAbPath]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.abPath categoryAbPath)
    (setv self.category (self.pathData.getNameFromPath (str categoryAbPath)))
    (when (. (StringValidationUtil.getInstance) (isEmpty self.category))
      (setv self.isRealRoot_field True)
      (setv self.category (. (CategoryData.getInstance) ROOTCATEGORY)))
    (self.initPath)
    (self.log)
    None)
  (defn _constructor2_2 [self #^ TransformInfoInterface transformInfoInterface #^ Node node]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryUtil [CategoryUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv categoryPath (CategoryUtil.getNameFromNode node))
    (setv self.abPath (AbPath categoryPath (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.category (self.pathData.getNameFromPath categoryPath))
    (when (. (StringValidationUtil.getInstance) (isEmpty self.category))
      (setv self.isRealRoot_field True)
      (setv self.category (. (CategoryData.getInstance) ROOTCATEGORY)))
    (self.initPath)
    (self.log)
    None)
  (defn _constructor2_3 [self #^ TransformInfoInterface transformInfoInterface #^ HashMap categoryPropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv categoryPath (java_new_string (categoryPropertiesHashMap.get (. (CategoryData.getInstance) NAME))))
    (setv self.abPath (AbPath categoryPath (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.category (self.pathData.getNameFromPath categoryPath))
    (when (. (StringValidationUtil.getInstance) (isEmpty self.category))
      (setv self.isRealRoot_field True)
      (setv self.category (. (CategoryData.getInstance) ROOTCATEGORY)))
    (self.initPath)
    (self.log)
    None)
  (defn initPath [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (setv transformInfoHttpStoreInterface self.transformInfoInterface)
    (setv storeFrontInterface (StoreFrontFactory.getInstance (transformInfoHttpStoreInterface.getStoreName)))
    (setv postPath (+ (if (is-not (setx _js (storeFrontInterface.getCurrentHostNamePath)) None) _js "null") (if (is-not (setx _js (storeFrontInterface.getCategoryPath)) None) _js "null")))
    (setv httpServletRequest (. (transformInfoHttpStoreInterface.getPageContext) (getRequest)))
    (setv self.webAppAbPath (AbPath (+ (java_str (httpServletRequest.getContextPath)) (if (is-not postPath None) postPath "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
    (self.setRootFilePath (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not postPath None) postPath "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn isRealRoot [self]
    (return self.isRealRoot_field))
  (defn isRoot [self]
    (return True))
  (defn getKey [self]
    (return (self.getValue)))
  (defn setPath [self #^ AbPath path]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv self.abPath path)
    None)
  (defn setRootFilePath [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv self.fileAbPath value)
    None)
  (defn getRootFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return self.fileAbPath))
  (defn getValue [self]
    (return self.category))
  (defn getWebAppPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return self.webAppAbPath))
  (defn getPath [self #^ CategoryHierarchyInterface categoryHierarchyInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return self.abPath))
  (defn getFileName [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (return (+ (if (is-not (setx _js (self.getValue)) None) _js "null") (if (is-not (setx _js (. (AbPathData.getInstance) EXTENSION_SEP)) None) _js "null") (if (is-not (setx _js (. (CategoryData.getInstance) UNCRYPTED_EXTENSION)) None) _js "null"))))
  (defn setValue [self #^ str value]
    (setv self.category value)
    None)
  (defn isValid [self]
    (return True))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv categoryHashMap (. (StdUtil.getInstance) (createHashMap)))
    (categoryHashMap.put (. (CategoryData.getInstance) NAME) (self.getValue))
    (return categoryHashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv categoryVector (BasicArrayListD))
    (categoryVector.add (self.getValue))
    (return categoryVector))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (return None))
  (defn log [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF (str (. (StringMaker) (append "filePath = ") (append (str self.fileAbPath)) (append "\npath = ") (append (str self.abPath)) (append "\ncategory = ") (append self.category))) self "log()"))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryUtil import CategoryUtil
; from org.allbinary.business.category.hierarchy.CategoryHierarchyInterface import CategoryHierarchyInterface
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

