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
; package org.allbinary.business.category.store.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.category.Category [Category])
(import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface [StoreThemeCategoryInterface])
(defclass [java_inherited_overloads] StoreThemeCategory [#* (java_bases Category StoreThemeCategoryInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "transformInfoInterface" None))
    (. (vars self) (setdefault "themeVector" None))
    None)
  (defn _init_fields [self]
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    (when (not-in "themeVector" (vars self))
      (setv self.themeVector None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 3)
        (__class__._constructor3 self #* args)
      (= (len args) 4)
        (__class__.__jconstructor4 self #* args)
      (= (len args) 5)
        (__class__._constructor5 self #* args))
    None)
  (defn __jconstructor4 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 3) None) (any (gfor base (. (type (get args 3)) __mro__) (= base.__name__ "CategoryPropertiesFactoryInterface")))))
      (__class__._constructor4_1 self #* args)
      (__class__._constructor4_2 self #* args))
    None)
  (defn _constructor3 [self #^ TransformInfoInterface transformInfoInterface #^ CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface #^ int level]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ categoryPropertiesFactoryInterface level))
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.themeVector (BasicArrayListD))
    None)
  (defn _constructor4_1 [self #^ TransformInfoInterface transformInfoInterface #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.themeVector (BasicArrayListD))
    None)
  (defn _constructor4_2 [self #^ TransformInfoInterface transformInfoInterface #^ Node node #^ CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface #^ int level]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ categoryPropertiesFactoryInterface level))
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.themeVector (BasicArrayListD))
    (self.addThemes node)
    None)
  (defn _constructor5 [self #^ TransformInfoInterface transformInfoInterface #^ Node node #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.themeVector (BasicArrayListD))
    (self.addThemes node)
    None)
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return self.transformInfoInterface))
  (defn addThemes [self #^ Node node]
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.visual.theme.ThemeData [ThemeData])
    (import org.allbinary.logic.visual.theme.ThemeValidation [ThemeValidation])
    (import org.allbinary.logic.visual.theme.ThemesData [ThemesData])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv themesNode (DomSearchHelper.getNode (. (ThemesData.getInstance) NAME) (node.getChildNodes)))
    (setv nodeList (themesNode.getChildNodes))
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv themeNode (nodeList.item index))
      (when (= (java_compare_to (themeNode.getNodeName) (. (ThemeData.getInstance) NAME)) 0)
        (self.themeVector.add (ThemeValidation self themeNode)))
      (+= index 1))
    None)
  (defn addTheme [self #^ ThemeValidation themeValidation]
    (import org.allbinary.logic.visual.theme.ThemeValidation [ThemeValidation])
    (self.themeVector.add themeValidation)
    None)
  (defn getThemes [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.themeVector))
  (defn isValid [self]
    (when (not (java_super_call (super) "isValid"))
      (return False))
    (return True))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.theme.ThemesData [ThemesData])
    (setv categoryHashMap (java_super_call (super) "toHashMap"))
    (categoryHashMap.put (. (ThemesData.getInstance) NAME) self.themeVector)
    (return categoryHashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv categoryVector (java_super_call (super) "toVector"))
    (return categoryVector)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface import CategoryPropertiesFactoryInterface
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.visual.theme.ThemeData import ThemeData
; from org.allbinary.logic.visual.theme.ThemeValidation import ThemeValidation
; from org.allbinary.logic.visual.theme.ThemesData import ThemesData
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

