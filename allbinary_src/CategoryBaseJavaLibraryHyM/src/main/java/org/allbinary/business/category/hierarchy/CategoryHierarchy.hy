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
; package org.allbinary.business.category.hierarchy
(import __future__ [annotations])
(import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
(defclass CategoryHierarchy [CategoryHierarchyInterface]
  (defn _init_fields [self]
    (when (not-in "rootCategoryInterface" (vars self))
      (setv self.rootCategoryInterface None))
    (when (not-in "parentCategoryInterface" (vars self))
      (setv self.parentCategoryInterface None))
    (when (not-in "level" (vars self))
      (setv self.level 0))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__.__jconstructor3 self #* args))
    None)
  (defn __jconstructor3 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "CategoryInterface")))) (isinstance (get args 2) int) (not (isinstance (get args 2) bool)))
      (__class__._constructor3_1 self #* args)
      (__class__._constructor3_2 self #* args))
    None)
  (defn _constructor2 [self rootCategoryInterface parentCategoryInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (__class__._init_fields self)
    (setv self.level 0)
    (self.setRoot rootCategoryInterface)
    (self.setParent parentCategoryInterface)
    None)
  (defn _constructor3_1 [self rootCategoryInterface parentCategoryInterface level]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (__class__._init_fields self)
    (setv self.level level)
    (self.setRoot rootCategoryInterface)
    (self.setParent parentCategoryInterface)
    None)
  (defn _constructor3_2 [self rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv levelString (. (StringUtil.getInstance) (getNonNull (categoryPropertiesHashMap.get (. (CategoryData.getInstance) LEVEL)))))
    (setv self.level (int (str levelString)))
    (self.setRoot rootCategoryInterface)
    (self.setParent parentCategoryInterface)
    None)
  (defn getLevel [self]
    (return self.level))
  (defn getLevelString [self]
    (return (str self.level)))
  (defn setLevel [self level]
    (setv self.level level)
    None)
  (defn setParent [self categoryInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (setv self.parentCategoryInterface categoryInterface)
    None)
  (defn setRoot [self categoryInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (setv self.rootCategoryInterface categoryInterface)
    None)
  (defn getRoot [self]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (return self.rootCategoryInterface))
  (defn getParent [self]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (return self.parentCategoryInterface)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.logic.string.StringUtil import StringUtil

