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
; package views.admin.inventory.download
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.admin.inventory.download.DownloadableInventoryItemView [DownloadableInventoryItemView])
(defclass [java_inherited_overloads] UpdateFileValidationView [#* (java_bases DownloadableInventoryItemView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings_pUpdateFileValidationView" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings_pUpdateFileValidationView (CommonStrings.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn isValid_j0 [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation [BasicItemValidation])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem [DownloadableItem])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation [DownloadableItemValidation])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv command (. (self.getRequestHashMap) (get GLOBALS2.ADMINCOMMAND)))
      (when (or (. (StringValidationUtil.getInstance) (isEmpty command)) (!= (java_compare_to command self.commonStrings_pUpdateFileValidationView.UPDATE) 0))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "Invalid AdminCommand=" (if (is-not command None) command "null")) self self.commonStrings_pUpdateFileValidationView.IS_VALID))
        (return False))
      (try
        (setv inventoryEntity (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
        (setv self.itemInterface (inventoryEntity.getItem self.id))
        (except [e MoneyException]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (self.logUtil.put "Existing Item With MoneyException" self self.commonStrings_pUpdateFileValidationView.IS_VALID e))))
      (when (is self.itemInterface None)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Item Does Not Exist" self self.commonStrings_pUpdateFileValidationView.IS_VALID))
        (return False))
      (when (= (java_predicate (BasicItemValidation self.itemInterface) "isValid") False)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "BasicItem is not valid" self self.commonStrings_pUpdateFileValidationView.IS_VALID))
        (return False))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
      (setv fullCategory (str (. (StringMaker) (append (URLGLOBALS.getWebappPath)) (append (storeFrontInterface.getCurrentHostNamePath)) (append (self.itemInterface.getCategory)))))
      (setv categoryFile (AbFile.createAbFile fullCategory))
      (when (not (java_predicate categoryFile "isDirectory"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "Category Does Not Exist: " (if (is-not fullCategory None) fullCategory "null")) self self.commonStrings_pUpdateFileValidationView.IS_VALID))
        (return False))
      (setv downloadableFileObject (. (self.getRequestHashMap) (get DownloadItemData.FILE)))
      (if (. (HttpFileUploadUtil.getInstance) (isValid downloadableFileObject))
        (do
          (setv fileItem downloadableFileObject)
          (setv fileName (fileItem.getName))
          (setv size (fileItem.getSize))
          ((getattr HttpFileUploadUtil "log_j1_2" HttpFileUploadUtil.log) fileItem)
          (if (= (self.isValid fileName size) False)
            (return False)
            (do
              (self.processFile fileItem)
              (. (self.getRequestHashMap) (put DownloadItemData.SIZE (str size))))))
        (. (self.getRequestHashMap) (remove DownloadItemData.FILE)))
      (setv licenseFileObject (. (self.getRequestHashMap) (get DownloadItemData.LICENSE_FILE)))
      (if (. (HttpFileUploadUtil.getInstance) (isValid licenseFileObject))
        (do
          (setv fileItem licenseFileObject)
          (setv fileName (fileItem.getName))
          (setv size (fileItem.getSize))
          ((getattr HttpFileUploadUtil "log_j1_2" HttpFileUploadUtil.log) fileItem)
          (if (= (self.isValid fileName size) False)
            None
            (self.processFile fileItem)))
        (. (self.getRequestHashMap) (remove DownloadItemData.LICENSE_FILE)))
      (setv extraFilesObject (. (self.getRequestHashMap) (get DownloadItemData.EXTRA_FILES)))
      (if (. (HttpFileUploadUtil.getInstance) (isValid extraFilesObject))
        (do
          (setv fileItem extraFilesObject)
          (setv fileName (fileItem.getName))
          (setv size (fileItem.getSize))
          ((getattr HttpFileUploadUtil "log_j1_2" HttpFileUploadUtil.log) fileItem)
          (if (= (self.isValid fileName size) False)
            None
            (do
              (self.processFile fileItem)
              (self.unzip fileItem))))
        (. (self.getRequestHashMap) (remove DownloadItemData.EXTRA_FILES)))
      (setv hashMap (self.getRequestHashMap))
      (hashMap.put self.basicItemData.ID (self.itemInterface.getId))
      (setv licenseObject (hashMap.get DownloadItemData.LICENSE_FILE))
      (if (is-not licenseObject None)
        (hashMap.put DownloadItemData.LICENSE_FILE (licenseObject.getName))
        (hashMap.put DownloadItemData.LICENSE_FILE (. (StringUtil.getInstance) EMPTY_STRING)))
      (setv fileObject (hashMap.get DownloadItemData.FILE))
      (if (is-not fileObject None)
        (hashMap.put DownloadItemData.FILE (fileObject.getName))
        (hashMap.put DownloadItemData.FILE (. (StringUtil.getInstance) EMPTY_STRING)))
      (setv self.downloadableItem (DownloadableItem hashMap))
      (setv downloadableItemValidation (DownloadableItemValidation self.downloadableItem))
      (when (= (java_predicate downloadableItemValidation "isValid") False)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "DownloadableItem is not valid" self self.commonStrings_pUpdateFileValidationView.IS_VALID))
        (return False))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Exception in validation" self self.commonStrings_pUpdateFileValidationView.IS_VALID e))
        (return False)))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo_j0 [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation [BasicItemValidation])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation [DownloadableItemValidation])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (setv command (. (self.getRequestHashMap) (get GLOBALS2.ADMINCOMMAND)))
      (when (or (. (StringValidationUtil.getInstance) (isEmpty command)) (!= (java_compare_to command self.commonStrings_pUpdateFileValidationView.UPDATE) 0))
        (return (. (StringUtil.getInstance) EMPTY_STRING)))
      (when (is self.itemInterface None)
        (setv ITEM_NOT_FOUND "Item Does Not Exist")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF ITEM_NOT_FOUND self "validationInfo()"))
        (return ITEM_NOT_FOUND))
      (setv basicItemValidation (BasicItemValidation self.itemInterface))
      (when (= (java_predicate basicItemValidation "isValid") False)
        (stringBuffer.append (basicItemValidation.validationInfo))
        (stringBuffer.append "<br/>"))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
      (setv fullCategory (str (. (StringMaker) (append (URLGLOBALS.getWebappPath)) (append (storeFrontInterface.getCurrentHostNamePath)) (append (self.itemInterface.getCategory)))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Category: " (if (is-not fullCategory None) fullCategory "null")) self "validationInfo()"))
      (setv categoryFile (AbFile.createAbFile fullCategory))
      (when (not (java_predicate categoryFile "isDirectory"))
        (stringBuffer.append "Category ")
        (stringBuffer.append (self.itemInterface.getCategory))
        (stringBuffer.append " does not exist.")
        (stringBuffer.append "<br />"))
      (setv downloadableFileObject (. (self.getRequestHashMap) (get DownloadItemData.FILE)))
      (if (. (HttpFileUploadUtil.getInstance) (isValid downloadableFileObject))
        (do
          (setv fileItem downloadableFileObject)
          (setv fileName (fileItem.getName))
          (setv size (fileItem.getSize))
          (self.validationInfo stringBuffer fileName size))
        (do
          (stringBuffer.append "Download File Missing")
          (stringBuffer.append "<br/>")))
      (setv licenseFileObject (. (self.getRequestHashMap) (get DownloadItemData.LICENSE_FILE)))
      (if (. (HttpFileUploadUtil.getInstance) (isValid licenseFileObject))
        (do
          (setv fileItem licenseFileObject)
          (setv fileName (fileItem.getName))
          (setv size (fileItem.getSize))
          (self.validationInfo stringBuffer fileName size))
        None)
      (setv extraFilesObject (. (self.getRequestHashMap) (get DownloadItemData.EXTRA_FILES)))
      (if (. (HttpFileUploadUtil.getInstance) (isValid extraFilesObject))
        (do
          (setv fileItem extraFilesObject)
          (setv fileName (fileItem.getName))
          (setv size (fileItem.getSize))
          (self.validationInfo stringBuffer fileName size))
        None)
      (when (is-not self.downloadableItem None)
        (setv downloadableItemValidation (DownloadableItemValidation self.downloadableItem))
        (when (= (java_predicate downloadableItemValidation "isValid") False)
          (setv log (downloadableItemValidation.validationInfo))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (self.logUtil.putF log self self.commonStrings_pUpdateFileValidationView.IS_VALID))
          (stringBuffer.append log)
          (stringBuffer.append "<br/>")))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Getting Validation Info")))
    None)
  (defn isValid_j2 [self #^ str fileName #^ long size]
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv fileData (FileData.getInstance))
    (if (> size fileData.MINDOWNLOADABLEFILESIZE)
      (if (< size fileData.MAXDOWNLOADABLEFILESIZE)
        (if (not (. (StringValidationUtil.getInstance) (isValidRequired fileName fileData.MINLEN fileData.MAXLEN)))
          (do
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
              (setv stringBuffer (StringMaker))
              (stringBuffer.append "File name is not valid: ")
              (stringBuffer.append fileName)
              (self.logUtil.putF (str stringBuffer) self self.commonStrings_pUpdateFileValidationView.IS_VALID))
            (return False))
          None)
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "File Size To Large: ")
            (stringBuffer.appendlong size)
            (stringBuffer.append ">")
            (stringBuffer.appendint fileData.MAXDOWNLOADABLEFILESIZE)
            (self.logUtil.putF (str stringBuffer) self self.commonStrings_pUpdateFileValidationView.IS_VALID))
          (return False)))
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "File Size To Small: ")
          (stringBuffer.appendlong size)
          (stringBuffer.append ">")
          (stringBuffer.appendint fileData.MINDOWNLOADABLEFILESIZE)
          (self.logUtil.putF (str stringBuffer) self self.commonStrings_pUpdateFileValidationView.IS_VALID))
        (return False)))
    (return True))
  (defn isValid [self #* args]
    (setv implementation (__class__.__dict__.get (+ "isValid_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isValid #* args))))
  (defn validationInfo_j3 [self #^ StringMaker stringBuffer #^ str fileName #^ long size]
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv fileData (FileData.getInstance))
    (when (> size fileData.MINDOWNLOADABLEFILESIZE)
      (if (< size fileData.MAXDOWNLOADABLEFILESIZE)
        (if (not (. (StringValidationUtil.getInstance) (isValidRequired fileName fileData.MINLEN fileData.MAXLEN)))
          (do
            (stringBuffer.append "File Name must be more than ")
            (stringBuffer.appendint fileData.MINLEN)
            (stringBuffer.append " and less than ")
            (stringBuffer.appendint fileData.MAXLEN)
            (stringBuffer.append " characters in length: ")
            (stringBuffer.append fileName)
            (stringBuffer.append "<br/>"))
          None)
        (do
          (stringBuffer.append "File Is Not The Right Size. ")
          (stringBuffer.appendint fileData.MINDOWNLOADABLEFILESIZE)
          (stringBuffer.append "< >")
          (stringBuffer.appendint fileData.MAXDOWNLOADABLEFILESIZE)
          (stringBuffer.append "<br/>"))))
    None)
  (defn validationInfo [self #* args]
    (setv implementation (__class__.__dict__.get (+ "validationInfo_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (validationInfo #* args))))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemValidation import BasicItemValidation
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData import DownloadItemData
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem import DownloadableItem
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation import DownloadableItemValidation
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil import HttpFileUploadUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileData import FileData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

