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
(defclass [java_inherited_overloads] AddFileValidationView [#* (java_bases InventoryItemView ValidationComponentInterface)]
  (setv #^ str ADDPRODUCT "Add Product")
  (setv #^ str NEXTSTEP None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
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
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv command (. (self.getRequestHashMap) (get GLOBALS2.ADMINCOMMAND)))
      (when (or (. (StringValidationUtil.getInstance) (isEmpty command)) (and (!= (java_compare_to command AddFileValidationView.ADDPRODUCT) 0) (!= (java_compare_to command AddFileValidationView.NEXTSTEP) 0)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Invalid AdminCommand: ")
          (stringBuffer.append command)
          (stringBuffer.append " must be: ")
          (stringBuffer.append AddFileValidationView.ADDPRODUCT)
          (stringBuffer.append " or ")
          (stringBuffer.append AddFileValidationView.NEXTSTEP)
          (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
        (return False))
      (setv basicItemValidation (BasicItemValidation self.itemInterface))
      (when (= (java_predicate basicItemValidation "isValid") False)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (basicItemValidation.validationInfo) self self.commonStrings.IS_VALID))
        (return False))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
      (self.itemInterface.setCategory (+ (if (is-not (setx _js (storeFrontInterface.getCategoryPath)) None) _js "null") (if (is-not (setx _js (self.itemInterface.getCategory)) None) _js "null")))
      (setv fullCategory (str (. (StringMaker) (append (URLGLOBALS.getWebappPath)) (append (storeFrontInterface.getCurrentHostNamePath)) (append (self.itemInterface.getCategory)))))
      (setv categoryFile (AbFile.createAbFile fullCategory))
      (when (not (java_predicate categoryFile "isDirectory"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "Category Does Not Exist: " (if (is-not fullCategory None) fullCategory "null")) self self.commonStrings.IS_VALID))
        (return False))
      (when (is-not (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance) (getItem (self.itemInterface.getId))) None)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Item Already Exists" self self.commonStrings.IS_VALID))
        (return False))
      (setv imageFileItemObject (. (self.getRequestHashMap) (get self.basicItemData.IMAGE)))
      (when (. (HttpFileUploadUtil.getInstance) (isValid imageFileItemObject))
        (setv fileItem imageFileItemObject)
        (setv fileName (fileItem.getName))
        (setv size (fileItem.getSize))
        ((getattr HttpFileUploadUtil "log_j1_2" HttpFileUploadUtil.log) fileItem)
        (when (= (self.isValid fileName size) False)
          (return False)))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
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
      (when (or (. (StringValidationUtil.getInstance) (isEmpty command)) (and (!= (java_compare_to command AddFileValidationView.ADDPRODUCT) 0) (!= (java_compare_to command AddFileValidationView.NEXTSTEP) 0)))
        (return (. (StringUtil.getInstance) EMPTY_STRING)))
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
        (stringBuffer.append " does not exist.<br />"))
      (try
        (when (is-not (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance) (getItem (self.itemInterface.getId))) None)
          (stringBuffer.append "Id is already in use. Refresh the page for a valid id.<br/>"))
        (except [e MoneyException]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (self.logUtil.putF "Existing Item With MoneyException" self "validationInfo()"))))
      (setv anyType (. (self.getRequestHashMap) (get self.basicItemData.IMAGE)))
      (when (. (HttpFileUploadUtil.getInstance) (isValid anyType))
        (setv fileItem anyType)
        (setv fileName (fileItem.getName))
        (setv fileItemFieldName (fileItem.getFieldName))
        (setv size (fileItem.getSize))
        (self.validationInfo stringBuffer fileName fileItemFieldName size))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Getting Validation Info")))
    None)
  (defn isValid_j2 [self #^ str fileName #^ long size]
    (import org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton [UploadMediaSingleton])
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv fileData (FileData.getInstance))
    (if (> size fileData.MINIMAGEFILESIZE)
      (do
        (if (< size fileData.MAXIMAGEFILESIZE)
          (if (not (. (StringValidationUtil.getInstance) (isValidRequired fileName fileData.MINLEN fileData.MAXLEN)))
            (return False)
            (do
              (setv pathData (AbPathData.getInstance))
              (setv extension (pathData.getExtension fileName))
              (setv uploadMedia (UploadMediaSingleton.getInstance))
              (when (and (not (uploadMedia.isWriterSupported extension)) (not (uploadMedia.isReaderSupported extension)))
                (return False))))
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
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "File Size To Small: ")
          (stringBuffer.appendlong size)
          (stringBuffer.append ">")
          (stringBuffer.appendint fileData.MINIMAGEFILESIZE)
          (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
        (return False)))
    (return True))
  (defn isValid [self #* args]
    (setv implementation (__class__.__dict__.get (+ "isValid_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isValid #* args))))
  (defn validationInfo_j4 [self #^ StringMaker stringBuffer #^ str fileName #^ str fileItemFieldName #^ long size]
    (import org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton [UploadMediaSingleton])
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv fileData (FileData.getInstance))
    (if (> size fileData.MINIMAGEFILESIZE)
      (when (= (java_compare_to fileItemFieldName self.basicItemData.IMAGE) 0)
        (if (< size fileData.MAXIMAGEFILESIZE)
          (if (not (. (StringValidationUtil.getInstance) (isValidRequired fileName fileData.MINLEN fileData.MAXLEN)))
            (do
              (stringBuffer.append "FileName must be >")
              (stringBuffer.appendint fileData.MINLEN)
              (stringBuffer.append " and <")
              (stringBuffer.appendint fileData.MAXLEN)
              (stringBuffer.append "<br/>"))
            (do
              (setv pathData (AbPathData.getInstance))
              (setv extension (pathData.getExtension fileName))
              (setv uploadMedia (UploadMediaSingleton.getInstance))
              (when (and (not (uploadMedia.isWriterSupported extension)) (not (uploadMedia.isReaderSupported extension)))
                (stringBuffer.append "Image type: ")
                (stringBuffer.append extension)
                (stringBuffer.append " not supported.<br />"))))
          (do
            (stringBuffer.append "Image File Is To Large. ")
            (stringBuffer.appendint fileData.MINIMAGEFILESIZE)
            (stringBuffer.append " < > ")
            (stringBuffer.appendint fileData.MAXIMAGEFILESIZE)
            (stringBuffer.append "<br/>"))))
      (do
        (stringBuffer.append "Image File Is To Small. ")
        (stringBuffer.appendint fileData.MINIMAGEFILESIZE)
        (stringBuffer.append " < > ")
        (stringBuffer.appendint fileData.MAXIMAGEFILESIZE)
        (stringBuffer.append "<br/>")))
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
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil import HttpFileUploadUtil
; from org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton import UploadMediaSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileData import FileData
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _AddFileValidationView_NEXTSTEP []
  (import org.allbinary.string.CommonLabels [CommonLabels])
  (return (+ (java_str (. (CommonLabels.getInstance) NEXT)) " Step")))

(lazy_static AddFileValidationView "NEXTSTEP" _AddFileValidationView_NEXTSTEP)

