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
; package org.allbinary.business.category.properties
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(import org.allbinary.logic.control.validate.ValidationInterface [ValidationInterface])
; Java interface
(defclass [java_inherited_overloads] CategoryPropertiesInterface [#* (java_bases TableMappingInterface ValidationInterface)]
  (defn setValue [self value]
    (raise (NotImplementedError)))
  (defn getValue [self]
    (raise (NotImplementedError)))
  (defn getWebAppPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getPath [self categoryHierarchyInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getFileName [self]
    (raise (NotImplementedError)))
  (defn isRoot [self]
    (raise (NotImplementedError)))
  (defn isRealRoot [self]
    (raise (NotImplementedError))))

; from org.allbinary.business.category.hierarchy.CategoryHierarchyInterface import CategoryHierarchyInterface
; from org.allbinary.logic.io.path.AbPath import AbPath

