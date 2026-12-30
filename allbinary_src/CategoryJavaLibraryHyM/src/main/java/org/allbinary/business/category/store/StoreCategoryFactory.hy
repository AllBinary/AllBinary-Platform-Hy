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
; package org.allbinary.business.category.store
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.category.CategoryAbstractFactory [CategoryAbstractFactory])
(import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
(defclass [java_inherited_overloads] StoreCategoryFactory [#* (java_bases CategoryAbstractFactory CategoryFactoryInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "transformInfoInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF self.commonStrings.START self "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"))
    (setv self.transformInfoInterface transformInfoInterface)
    None)
  (defn getRootInstance_j0 [self]
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory [RootStoreCategoryPropertiesFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory self.transformInfoInterface))
      (return (Category categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(String, int)" e))
        (return None)))
    None)
  (defn getRootInstance_j1 [self #^ AbPath categoryPath]
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.CategoryUtil [CategoryUtil])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory [RootStoreCategoryPropertiesFactory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv level (CategoryUtil.getPathLevel categoryPath))
      (setv categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory self.transformInfoInterface categoryPath))
      (return (Category categoryPropertiesFactoryInterface level))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(String, int)" e))
        (return None)))
    None)
  (defn getRootInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getRootInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getRootInstance #* args))))
  (defn getRootInstanceFromNode [self #^ Node node]
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.CategoryUtil [CategoryUtil])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory [RootStoreCategoryPropertiesFactory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory self.transformInfoInterface node))
      (setv categoryPath (AbPath (CategoryUtil.getNameFromNode node) (. (StringUtil.getInstance) EMPTY_STRING)))
      (setv level (CategoryUtil.getPathLevel categoryPath))
      (return (Category categoryPropertiesFactoryInterface level))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(String, int)" e))
        (return None)))
    None))

; from org.allbinary.business.category.Category import Category
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.business.category.CategoryUtil import CategoryUtil
; from org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface import CategoryPropertiesFactoryInterface
; from org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory import RootStoreCategoryPropertiesFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

