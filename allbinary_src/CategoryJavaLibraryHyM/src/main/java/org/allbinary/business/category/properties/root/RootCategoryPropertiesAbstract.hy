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
; package org.allbinary.business.category.properties.root
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface [RootCategoryPropertiesInterface])
(defclass RootCategoryPropertiesAbstract [RootCategoryPropertiesInterface]
  (defn _init_fields [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (setv self.category (. (CategoryData.getInstance) ROOTCATEGORY))
    (setv self.fileName (+ (if (is-not self.category None) self.category "null") (java_str (. (AbPathData.getInstance) EXTENSION_SEP)) (java_str (. (CategoryData.getInstance) UNCRYPTED_EXTENSION))))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getKey [self]
    (return (self.getValue)))
  (defn getValue [self]
    (return self.category))
  (defn setValue [self #^ str value]
    (raise (Exception "No Value Allowed")))
  (defn setRootFilePath_j1_1 [self #^ AbPath value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (RuntimeError)))
  (defn setRootFilePath_j1_2 [self #^ str value]
    (raise (Exception "No Value Allowed")))
  (defn setRootFilePath [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "setRootFilePath_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "setRootFilePath_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "setRootFilePath_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setRootFilePath #* args))))
  (defn getRootFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (Exception "No Value Allowed")))
  (defn isRealRoot [self]
    (raise (Exception "No A Real Root")))
  (defn isRoot [self]
    (raise (Exception "Root but not implemented")))
  (defn getWebAppPath [self #^ CategoryHierarchyInterface categoryHierarchyInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (raise (Exception "Not Root")))
  (defn getPath [self #^ CategoryHierarchyInterface categoryHierarchyInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath.createAbPath)))
  (defn getFileName [self]
    (return self.fileName))
  (defn isValid [self]
    (return True))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv categoryHashMap (. (StdUtil.getInstance) (createHashMap)))
    (categoryHashMap.put (. (CategoryData.getInstance) NAME) self.category)
    (return categoryHashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv categoryVector (BasicArrayListD))
    (categoryVector.add self.category)
    (return categoryVector))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (return None)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.hierarchy.CategoryHierarchyInterface import CategoryHierarchyInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

