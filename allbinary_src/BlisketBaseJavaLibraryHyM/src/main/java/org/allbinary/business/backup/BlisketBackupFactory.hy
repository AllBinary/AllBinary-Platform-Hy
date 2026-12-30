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
; package org.allbinary.business.backup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BlisketBackupFactory []
  (setv #^ BlisketBackupFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.directory (Directory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BlisketBackupFactory.instance))
  (defn getFileBasicArrayList [self #^ str pathString]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv path (AbPath pathString self.stringUtil.EMPTY_STRING))
    (setv file (AbFile.createAbFileFromAbPath path))
    (return ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "search_j2_2" self.directory.search) self.directory.search) file True)))
  (defn backup_j0 [self]
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (self.logUtil.putF self.commonStrings.START self "backup()")
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (URLGLOBALS.getWebappPath))
      (stringBuffer.append (. (PATH_GLOBALS.getInstance) BACKUP_PATH))
      (setv backupPath (str stringBuffer))
      (setv path (AbPath backupPath self.stringUtil.EMPTY_STRING))
      (setv fileBasicArrayList (self.getFileBasicArrayList backupPath))
      (self.backup fileBasicArrayList (+ (if (is-not (setx _js (path.toFileSystemString)) None) _js "null") "backup.zip"))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e)))
    None)
  (defn backupViews [self]
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity [StoreFrontsEntity])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (self.logUtil.putF self.commonStrings.START self "backupViews()")
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (URLGLOBALS.getWebappPath))
      (stringBuffer.append (. (PATH_GLOBALS.getInstance) BACKUP_PATH))
      (setv backupPath (str stringBuffer))
      (setv path (AbPath backupPath self.stringUtil.EMPTY_STRING))
      (setv fileBasicArrayList (BasicArrayListD))
      (setv storeFrontsEntity (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance)))
      (setv storeFrontNamesBasicArrayList (storeFrontsEntity.getStoreFrontNames))
      (setv size (storeFrontNamesBasicArrayList.size))
      (setv nextStore None)
      (setv viewsPath None)
      (for [index (range 0 size)]
        (setv nextStore (storeFrontNamesBasicArrayList.get index))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append (URLGLOBALS.getWebappPath))
        (stringBuffer.append (. (PATH_GLOBALS.getInstance) VIEWS_PATH))
        (stringBuffer.append nextStore)
        (setv viewsPath (str stringBuffer))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Backup Store Views: ")
        (stringBuffer.append nextStore)
        (stringBuffer.append " from: ")
        (stringBuffer.append viewsPath)
        (PreLogUtil.put (str stringBuffer) self "backupViews()")
        (fileBasicArrayList.addAllList (self.getFileBasicArrayList viewsPath)))
      (self.backup fileBasicArrayList (+ (if (is-not (setx _js (path.toFileSystemString)) None) _js "null") "backupViews.zip"))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "backupViews()" e)))
    None)
  (defn backupResources [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity [StoreFrontsEntity])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (self.logUtil.putF self.commonStrings.START self "backupResources()")
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (URLGLOBALS.getWebappPath))
      (stringBuffer.append (. (PATH_GLOBALS.getInstance) BACKUP_PATH))
      (setv backupPath (str stringBuffer))
      (setv path (AbPath backupPath self.stringUtil.EMPTY_STRING))
      (setv fileBasicArrayList (BasicArrayListD))
      (setv storeFrontsEntity (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance)))
      (setv storeFrontNamesBasicArrayList (storeFrontsEntity.getStoreFrontNames))
      (setv size (storeFrontNamesBasicArrayList.size))
      (setv nextStore None)
      (setv storeFrontInterface None)
      (setv resourcesPath None)
      (for [index (range 0 size)]
        (setv nextStore (storeFrontNamesBasicArrayList.get index))
        (setv storeFrontInterface (storeFrontsEntity.getStoreFrontInterface nextStore))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append (URLGLOBALS.getWebappPath))
        (stringBuffer.append (storeFrontInterface.getCurrentHostNamePath))
        (stringBuffer.append (storeFrontInterface.getCategoryPath))
        (setv resourcesPath (str stringBuffer))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Backup Store Resrouces: ")
        (stringBuffer.append nextStore)
        (stringBuffer.append " from: ")
        (stringBuffer.append resourcesPath)
        (PreLogUtil.put (str stringBuffer) self "backupResources()")
        (fileBasicArrayList.addAllList (self.getFileBasicArrayList resourcesPath)))
      (self.backup fileBasicArrayList (+ (if (is-not (setx _js (path.toFileSystemString)) None) _js "null") "backupResources.zip"))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "backupResources()" e)))
    None)
  (defn backupJsps [self]
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity [StoreFrontsEntity])
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory [StoreFrontsEntityFactory])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (self.logUtil.putF self.commonStrings.START self "backupJsps()")
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (URLGLOBALS.getWebappPath))
      (stringBuffer.append (. (PATH_GLOBALS.getInstance) BACKUP_PATH))
      (setv backupPath (str stringBuffer))
      (setv path (AbPath backupPath self.stringUtil.EMPTY_STRING))
      (setv fileBasicArrayList (BasicArrayListD))
      (setv storeFrontsEntity (. (StoreFrontsEntityFactory.getInstance) (getStoreFrontsEntityInstance)))
      (setv storeFrontNamesBasicArrayList (storeFrontsEntity.getStoreFrontNames))
      (setv size (storeFrontNamesBasicArrayList.size))
      (setv nextStore None)
      (for [index (range 0 size)]
        (setv nextStore (storeFrontNamesBasicArrayList.get index))
        (PreLogUtil.put (+ "Backup Store Jsps: " (if (is-not nextStore None) nextStore "null")) self "backupJsps()")
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append (URLGLOBALS.getWebappPath))
        (stringBuffer.append nextStore)
        (fileBasicArrayList.addAllList (self.getFileBasicArrayList (str stringBuffer))))
      (self.backup fileBasicArrayList (+ (if (is-not (setx _js (path.toFileSystemString)) None) _js "null") "backupJsps.zip"))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "backupJsps()" e)))
    None)
  (defn backup_j2 [self #^ BasicArrayList fileBasicArrayList #^ str zipFile]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.file.zip.ZipFileUtil [ZipFileUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv stringBuffer (StringMaker))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append "ZipFile: ")
      (stringBuffer.append zipFile)
      (stringBuffer.append " BasicArrayList: ")
      (stringBuffer.appendint (fileBasicArrayList.size))
      (PreLogUtil.put (+ "Creating Backup Zip File: " (if (is-not (setx _js (str stringBuffer)) None) _js "null")) self "backup()")
      (. (ZipFileUtil.getInstance) (create zipFile fileBasicArrayList))
      (self.logUtil.putF "Created Backup Zip File" self "backup()")
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "backup()" e)))
    None)
  (defn backup [self #* args]
    (setv implementation (__class__.__dict__.get (+ "backup_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (backup #* args)))))

; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity import StoreFrontsEntity
; from org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory import StoreFrontsEntityFactory
; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.file.zip.ZipFileUtil import ZipFileUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _BlisketBackupFactory_instance []
  (return (BlisketBackupFactory)))

(lazy_static BlisketBackupFactory "instance" _BlisketBackupFactory_instance)

