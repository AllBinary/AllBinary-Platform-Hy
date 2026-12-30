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
; package views.admin.inventory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.admin.inventory.InventoryItemView [InventoryItemView])
(defclass [java_inherited_overloads] UpdateFileValidationView [#* (java_bases InventoryItemView ValidationComponentInterface)]
  (setv #^ str UPDATEPRODUCT None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn isValid_j0 [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemValidation [BasicItemValidation])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv command (. (self.getRequestHashMap) (get GLOBALS2.ADMINCOMMAND)))
      (when (or (is command None) (!= (java_compare_to command UpdateFileValidationView.UPDATEPRODUCT) 0))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "Invalid AdminCommand=" (if (is-not command None) command "null")) self self.commonStrings.IS_VALID))
        (return False))
      (when (= (java_predicate (BasicItemValidation self.itemInterface) "isValid") False)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "BasicItem is not valid" self self.commonStrings.IS_VALID))
        (return False))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (URLGLOBALS.getWebappPath))
      (stringBuffer.append (storeFrontInterface.getCurrentHostNamePath))
      (stringBuffer.append (self.itemInterface.getCategory))
      (setv fullCategory (str stringBuffer))
      (setv categoryFile (AbFile.createAbFile fullCategory))
      (when (not (java_predicate categoryFile "isDirectory"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "Category Does Not Exist: " (if (is-not fullCategory None) fullCategory "null")) self self.commonStrings.IS_VALID))
        (return False))
      (setv inventoryEntity (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
      (when (is (inventoryEntity.getItem (self.itemInterface.getId)) None)
        (return False))
      (setv anyType (. (self.getRequestHashMap) (get self.basicItemData.IMAGE)))
      (when (. (HttpFileUploadUtil.getInstance) (isValid anyType))
        (setv fileItem anyType)
        (setv size (fileItem.getSize))
        (setv fileName (fileItem.getName))
        ((getattr HttpFileUploadUtil "log_j1_2" HttpFileUploadUtil.log) fileItem)
        (when (= (self.isValid fileName size) False)
          (return False)))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.put "Exception in validation" self self.commonStrings.IS_VALID e))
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
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (setv command (. (self.getRequestHashMap) (get GLOBALS2.ADMINCOMMAND)))
    (when (or (is command None) (!= (java_compare_to command UpdateFileValidationView.UPDATEPRODUCT) 0))
      (return (. (CommonSeps.getInstance) SPACE)))
    (stringBuffer.append (. (BasicItemValidation self.itemInterface) (validationInfo)))
    (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
    (setv fullCategory (+ (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null") (if (is-not (setx _js (storeFrontInterface.getCurrentHostNamePath)) None) _js "null") (if (is-not (setx _js (self.itemInterface.getCategory)) None) _js "null")))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Category: " (if (is-not fullCategory None) fullCategory "null")) self "validationInfo()"))
    (try
      (when (is (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance) (getItem (self.itemInterface.getId))) None)
        (stringBuffer.append "Item does not exist.<br>"))
      (except [e MoneyException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Existing Item With MoneyException" self "validationInfo()"))))
    (setv anyType (. (self.getRequestHashMap) (get self.basicItemData.IMAGE)))
    (when (. (HttpFileUploadUtil.getInstance) (isValid anyType))
      (setv fileItem anyType)
      (setv size (fileItem.getSize))
      (setv fileName (fileItem.getName))
      (setv fileItemFieldName (fileItem.getFieldName))
      (self.validationInfo stringBuffer fileName fileItemFieldName size))
    (return (str stringBuffer)))
  (defn isValid_j2 [self #^ str fileName #^ long size]
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv fileData (FileData.getInstance))
    (when (> size fileData.MINIMAGEFILESIZE)
      (if (< size fileData.MAXIMAGEFILESIZE)
        (when (not (. (StringValidationUtil.getInstance) (isValidRequired fileName fileData.MINLEN fileData.MAXLEN)))
          (return False))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "File Size To Large: ")
            (stringBuffer.appendlong size)
            (stringBuffer.append ">")
            (stringBuffer.appendint fileData.MAXIMAGEFILESIZE)
            (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
          (return False)))
      (self.processImageFiles))
    (return True))
  (defn isValid [self #* args]
    (setv implementation (__class__.__dict__.get (+ "isValid_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isValid #* args))))
  (defn validationInfo_j4 [self #^ StringMaker stringBuffer #^ str fileName #^ str fileItemFieldName #^ long size]
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv fileData (FileData.getInstance))
    (when (> size fileData.MINIMAGEFILESIZE)
      (when (= (java_compare_to fileItemFieldName self.basicItemData.IMAGE) 0)
        (if (< size fileData.MAXIMAGEFILESIZE)
          (when (not (. (StringValidationUtil.getInstance) (isValidRequired fileName fileData.MINLEN fileData.MAXLEN)))
            (stringBuffer.append "FileName must be >")
            (stringBuffer.appendint fileData.MINLEN)
            (stringBuffer.append "and <")
            (stringBuffer.appendint fileData.MAXLEN)
            (stringBuffer.append "<br />"))
          (do
            (stringBuffer.append "Image File Is Not The Right Size. ")
            (stringBuffer.appendint fileData.MINIMAGEFILESIZE)
            (stringBuffer.append "< > ")
            (stringBuffer.appendint fileData.MAXIMAGEFILESIZE)
            (stringBuffer.append "<br />")))))
    None)
  (defn validationInfo [self #* args]
    (setv implementation (__class__.__dict__.get (+ "validationInfo_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (validationInfo #* args))))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemValidation import BasicItemValidation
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
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _UpdateFileValidationView_UPDATEPRODUCT []
  (import org.allbinary.string.CommonStrings [CommonStrings])
  (return (. (CommonStrings.getInstance) UPDATE)))

(lazy_static UpdateFileValidationView "UPDATEPRODUCT" _UpdateFileValidationView_UPDATEPRODUCT)

