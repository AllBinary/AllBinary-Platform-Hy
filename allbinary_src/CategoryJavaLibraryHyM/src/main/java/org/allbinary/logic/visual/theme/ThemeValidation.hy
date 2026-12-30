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
; package org.allbinary.logic.visual.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.ValidationInterface [ValidationInterface])
(import org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface [CompositeTransformInfoInterface])
(import org.allbinary.logic.visual.theme.ThemeInterface [ThemeInterface])
(defclass ThemeValidation [#* (java_bases ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface)]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    (when (not-in "styleValidationInterface" (vars self))
      (setv self.styleValidationInterface None))
    (when (not-in "themeName" (vars self))
      (setv self.themeName None))
    (when (not-in "themePreviewImageName" (vars self))
      (setv self.themePreviewImageName None))
    (when (not-in "webAppAbPath" (vars self))
      (setv self.webAppAbPath None))
    (when (not-in "categoryAbPath" (vars self))
      (setv self.categoryAbPath None))
    (when (not-in "fileAbPath" (vars self))
      (setv self.fileAbPath None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 3)
        (__class__._constructor3 self #* args)
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "HashMap")))))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn _constructor3 [self #^ TransformInfoInterface transformInfoInterface #^ CssStyleValidation cssStyleValidation #^ str categoryThemePath]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.io.path.PathUtil [PathUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation [CssStyleValidation])
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv pathData (AbPathData.getInstance))
    (setv pathUtil (PathUtil.getInstance))
    (setv self.categoryAbPath (pathUtil.removeNameFromPath categoryThemePath))
    (setv self.themeName (pathData.getNameFromPath categoryThemePath))
    (setv self.styleValidationInterface cssStyleValidation)
    (self.init)
    None)
  (defn _constructor2_1 [self #^ TransformInfoInterface transformInfoInterface #^ HashMap hashMap]
    (import org.allbinary.logic.visual.theme.ThemeData [ThemeData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.io.path.PathUtil [PathUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv categoryThemeAbPath (AbPath (hashMap.get (. (ThemeData.getInstance) PATH)) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv pathData (AbPathData.getInstance))
    (setv pathUtil (PathUtil.getInstance))
    (setv self.categoryAbPath (pathUtil.removeNameFromPath (str categoryThemeAbPath)))
    (setv self.themeName (pathData.getNameFromPath (str categoryThemeAbPath)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "CategoryThemePath: ")
      (stringBuffer.append (str categoryThemeAbPath))
      (stringBuffer.append " & CategoryPath: ")
      (stringBuffer.append (str self.categoryAbPath))
      (stringBuffer.append " & ThemeName: ")
      (stringBuffer.append self.themeName)
      (self.logUtil.putF "Http Request Constructor" self (str stringBuffer)))
    (self.init)
    None)
  (defn _constructor2_2 [self #^ StoreThemeCategoryInterface storeThemeCategoryInterface #^ Node node]
    (import org.allbinary.logic.visual.theme.ThemeData [ThemeData])
    (import org.allbinary.logic.visual.theme.ThemeData [ThemeData])
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface [StoreThemeCategoryInterface])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.transformInfoInterface (storeThemeCategoryInterface.getTransformInfoInterface))
    (setv self.categoryAbPath (storeThemeCategoryInterface.getPath))
    (setv themeNameNode (DomSearchHelper.getNode (. (ThemeData.getInstance) NAME) (node.getChildNodes)))
    (setv valueNode (DomSearchHelper.getNode DomData.VALUE (themeNameNode.getChildNodes)))
    (setv self.themeName (DomNodeHelper.getTextNodeValue valueNode))
    (setv previewImageNameNode (DomSearchHelper.getNode (. (ThemeData.getInstance) PREVIEW_IMAGE_NAME) (node.getChildNodes)))
    (setv previewImageNameValueNode (DomSearchHelper.getNode DomData.VALUE (previewImageNameNode.getChildNodes)))
    (setv self.themePreviewImageName (DomNodeHelper.getTextNodeValue previewImageNameValueNode))
    (setv self.webAppAbPath (storeThemeCategoryInterface.getWebAppPath))
    (self.init storeThemeCategoryInterface)
    None)
  (defn init_j0 [self]
    (import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryFactory [StoreThemeCategoryFactory])
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface [StoreThemeCategoryInterface])
    (import org.allbinary.data.tree.category.CategoryLoaderFactory [CategoryLoaderFactory])
    (import org.allbinary.data.tree.category.CategoryLoaderInterface [CategoryLoaderInterface])
    (setv categoryFactoryInterface (StoreThemeCategoryFactory (self.getTransformInfoInterface)))
    (setv categoryLoaderInterface (CategoryLoaderFactory.getInstance categoryFactoryInterface))
    (setv rootStoreThemeCategoryInterface (categoryFactoryInterface.getRootInstance))
    (self.init rootStoreThemeCategoryInterface)
    None)
  (defn init_j1 [self #^ StoreThemeCategoryInterface storeThemeCategoryInterface]
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface [StoreThemeCategoryInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.fileAbPath (AbPath (+ (if (is-not (setx _js (str (storeThemeCategoryInterface.getRootFilePath))) None) _js "null") (if (is-not (setx _js (str self.categoryAbPath)) None) _js "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv self.webAppAbPath (storeThemeCategoryInterface.getWebAppPath))
    None)
  (defn init [self #* args]
    (setv implementation (__class__.__dict__.get (+ "init_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (init #* args))))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return self.transformInfoInterface))
  (defn getName [self]
    (return self.themeName))
  (defn getPreviewImageName [self]
    (return self.themePreviewImageName))
  (defn getPreviewImagePath [self]
    (return (+ (if (is-not (setx _js (str self.webAppAbPath)) None) _js "null") (if (is-not (setx _js (str self.categoryAbPath)) None) _js "null"))))
  (defn getPath [self]
    (return (str self.categoryAbPath)))
  (defn getCssStyleValidation [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation [CssStyleValidation])
    (import org.w3c.dom.Document [Document])
    (when (is self.styleValidationInterface None)
      (setv cssStyleFileAbPath (AbPath (str self.fileAbPath) (+ (if (is-not self.themeName None) self.themeName "null") (if (is-not (setx _js (. (AbPathData.getInstance) EXTENSION_SEP)) None) _js "null") (if (is-not (setx _js (. (CategoryData.getInstance) UNCRYPTED_EXTENSION)) None) _js "null"))))
      (setv cryptFileReader (CryptFileReader (. (CategoryData.getInstance) UNCRYPTED_EXTENSION) (. (CategoryData.getInstance) ENCRYPTED_EXTENSION)))
      (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) (cryptFileReader.get cssStyleFileAbPath)))
      (setv self.styleValidationInterface (CssStyleValidation document)))
    (return self.styleValidationInterface))
  (defn isValid [self]
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv isValid True)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF self.commonStrings.START self self.commonStrings.IS_VALID))
      (when (not (. (StringValidationUtil.getInstance) (isValidRequired (str self.categoryAbPath) AbSqlData.MINSTRING AbSqlData.MAXSTRING)))
        (setv isValid False))
      (when (not (. (StringValidationUtil.getInstance) (isValidRequired self.themeName AbSqlData.MINSTRING AbSqlData.MAXSTRING)))
        (setv isValid False))
      (when (not (java_predicate (self.getCssStyleValidation) "isValid"))
        (setv isValid False))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "End: " (java_str isValid)) self self.commonStrings.IS_VALID))
      (return isValid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Theme Validation Error")
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Validating Form")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn getKey [self]
    (return (self.getName)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add (self.getName))
    (vector.add (self.getPath))
    (vector.add (self.getPreviewImageName))
    (vector.add (self.getPreviewImagePath))
    (return vector))
  (defn toHashMap [self]
    (import org.allbinary.logic.visual.theme.ThemeData [ThemeData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv themeData (ThemeData.getInstance))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put themeData.NAME (self.getName))
    (hashMap.put themeData.PATH (self.getPath))
    (hashMap.put themeData.PREVIEW_IMAGE_NAME (self.getPreviewImageName))
    (hashMap.put themeData.PREVIEW_IMAGE_PATH (self.getPreviewImagePath))
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.theme.ThemeData [ThemeData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document (. (ThemeData.getInstance) NAME) (self.toHashMap)))
    (setv domNodeInterface (self.getCssStyleValidation))
    (node.appendChild (domNodeInterface.toXmlNode document))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryFactoryInterface import CategoryFactoryInterface
; from org.allbinary.business.category.store.theme.StoreThemeCategoryFactory import StoreThemeCategoryFactory
; from org.allbinary.business.category.store.theme.StoreThemeCategoryInterface import StoreThemeCategoryInterface
; from org.allbinary.data.tree.category.CategoryLoaderFactory import CategoryLoaderFactory
; from org.allbinary.data.tree.category.CategoryLoaderInterface import CategoryLoaderInterface
; from org.allbinary.data.tree.dom.DomData import DomData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlData import AbSqlData
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.io.path.PathUtil import PathUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation import CssStyleValidation
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

