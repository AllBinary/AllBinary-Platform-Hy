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
; package org.allbinary.business.category
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(import org.allbinary.logic.control.validate.ValidationInterface [ValidationInterface])
; Java interface
(defclass [java_inherited_overloads] CategoryInterface [#* (java_bases TableMappingInterface ValidationInterface)]
  (defn getChildNodes [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn addChildProperty [self categoryPropertiesInterface]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (raise (NotImplementedError)))
  (defn addChild [self categoryInterface]
    (raise (NotImplementedError)))
  (defn removeChild [self categoryInterface]
    (raise (NotImplementedError)))
  (defn isLeaf [self]
    (raise (NotImplementedError)))
  (defn getProperties [self]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (raise (NotImplementedError)))
  (defn setProperties [self categoryPropertiesInterface]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (raise (NotImplementedError)))
  (defn getHierarchy [self]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (raise (NotImplementedError)))
  (defn setHierarchy [self categoryHierarchyInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (raise (NotImplementedError)))
  (defn getPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getWebAppPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getRootFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn log [self]
    (raise (NotImplementedError))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.category.hierarchy.CategoryHierarchyInterface import CategoryHierarchyInterface
; from org.allbinary.business.category.properties.CategoryPropertiesInterface import CategoryPropertiesInterface
; from org.allbinary.logic.io.path.AbPath import AbPath

