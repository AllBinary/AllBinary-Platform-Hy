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
; package org.allbinary.data.tree.category
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.category.CategoryPrivateTree [CategoryPrivateTree])
(import org.allbinary.data.tree.category.CategoryModifierTreeInterface [CategoryModifierTreeInterface])
(defclass [java_inherited_overloads] CategoryModifierTree [#* (java_bases CategoryPrivateTree CategoryModifierTreeInterface)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "directory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.directory (Directory.getInstance))
    None)
  (defn __init__ [self categoryFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ categoryFactoryInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF self.commonStrings.START self "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)"))
    None)
  (defn insert [self parentCategoryInterface newChildCategoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_insert_unlocked") (__get__ self __class__)) parentCategoryInterface newChildCategoryInterface)))
    None)
  (defn _insert_unlocked [self parentCategoryInterface newChildCategoryInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (self.logUtil.putF "Inserting" self "insert()"))
      (if (java_predicate parentCategoryInterface "isValid")
        (do
          (parentCategoryInterface.addChild newChildCategoryInterface)
          (setv directoryToBeCreatedAbPath (AbPath (+ (str (newChildCategoryInterface.getRootFilePath)) (str (newChildCategoryInterface.getPath))) (. (StringUtil.getInstance) EMPTY_STRING)))
          (self.directory.create directoryToBeCreatedAbPath)
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
            (self.logUtil.putF "Saving" self "insert()"))
          (self.save parentCategoryInterface)
          (self.save newChildCategoryInterface))
        (raise (Exception "Will Not Add Null Category")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "insert" e))))
    None)
  (defn delete [self parentCategoryInterface existingChildCategoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_delete_unlocked") (__get__ self __class__)) parentCategoryInterface existingChildCategoryInterface)))
    None)
  (defn _delete_unlocked [self parentCategoryInterface existingChildCategoryInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (if (java_predicate parentCategoryInterface "isValid")
        (do
          (parentCategoryInterface.addChild existingChildCategoryInterface)
          (setv directoryToBeDeletedAbPath (AbPath (+ (str (existingChildCategoryInterface.getRootFilePath)) (str (existingChildCategoryInterface.getPath))) (. (StringUtil.getInstance) EMPTY_STRING)))
          (self.delete existingChildCategoryInterface)
          (parentCategoryInterface.removeChild existingChildCategoryInterface)
          (self.save parentCategoryInterface)
          (self.directory.remove directoryToBeDeletedAbPath))
        (raise (Exception "Will Not Add Null Category")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e))))
    None)
  (setv _declared_delete delete)
  (defn delete [self #* args #** kwargs]
    (when (and (= (+ (len args) (len kwargs)) 2) (or kwargs (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "CategoryInterface")))))))
      (return (__class__._declared_delete self #* args #** kwargs)))
    (return (. (super) (delete #* args #** kwargs)))))

; from org.allbinary.business.category.CategoryFactoryInterface import CategoryFactoryInterface
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

