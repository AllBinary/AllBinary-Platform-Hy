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
; package org.allbinary.business.category.properties.root.store.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
(defclass RootStoreThemeCategoryPropertiesFactory [CategoryPropertiesFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "categoryPropertiesInterface" (vars self))
      (setv self.categoryPropertiesInterface None))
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
    (import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties [RootStoreThemeCategoryProperties])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (RootStoreThemeCategoryProperties transformInfoInterface))
    None)
  (defn _constructor2_1 [self #^ TransformInfoInterface transformInfoInterface #^ AbPath abPath]
    (import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties [RootStoreThemeCategoryProperties])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (RootStoreThemeCategoryProperties transformInfoInterface abPath))
    None)
  (defn _constructor2_2 [self #^ TransformInfoInterface transformInfoInterface #^ Node node]
    (import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties [RootStoreThemeCategoryProperties])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (RootStoreThemeCategoryProperties transformInfoInterface node))
    None)
  (defn _constructor2_3 [self #^ TransformInfoInterface transformInfoInterface #^ HashMap categoryPropertiesHashMap]
    (import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryProperties [RootStoreThemeCategoryProperties])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (RootStoreThemeCategoryProperties transformInfoInterface categoryPropertiesHashMap))
    None)
  (defn getInstance [self]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return self.categoryPropertiesInterface)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
        (return None)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.business.category.properties.CategoryPropertiesInterface import CategoryPropertiesInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

