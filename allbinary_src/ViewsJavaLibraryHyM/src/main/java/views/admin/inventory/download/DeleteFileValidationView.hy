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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.admin.inventory.download.DownloadableInventoryItemView [DownloadableInventoryItemView])
(defclass [java_inherited_overloads] DeleteFileValidationView [#* (java_bases DownloadableInventoryItemView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "downloadItemId" None))
    None)
  (defn _init_fields [self]
    (when (not-in "downloadItemId" (vars self))
      (setv self.downloadItemId None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface (. (StringUtil.getInstance) EMPTY_STRING)))
    (__class__._init_fields self)
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (setv hashMap (. (RequestParams self.request) (toHashMap)))
    (when (is hashMap None)
      (raise (Exception "No Request Params Found")))
    (setv self.id (hashMap.get self.basicItemData.ID))
    (setv self.downloadItemId (hashMap.get DownloadItemData.ID))
    None)
  (defn isValid [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity [DownloadItemsEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory [DownloadItemsEntityFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (try
      (when (or (is self.id None) (not (. (StringValidationUtil.getInstance) (isNumber self.id))))
        (return False))
      (setv inventoryEntity (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
      (setv self.itemInterface (inventoryEntity.getItem self.id))
      (when (is self.itemInterface None)
        (return False))
      (setv downloadItemsEntity (. (DownloadItemsEntityFactory.getInstance) (getDownloadItemsEntityInstance)))
      (setv vector (downloadItemsEntity.getForItem self.id self.downloadItemId))
      (when (!= (vector.size) 1)
        (return False))
      (return True)
      (except [e Exception]
        (return False)))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity [DownloadItemsEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory [DownloadItemsEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (try
      (setv stringBuffer (StringMaker))
      (when (or (is self.id None) (not (. (StringValidationUtil.getInstance) (isNumber self.id))))
        (stringBuffer.append "Id is not valid.<br />"))
      (when (is (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance) (getItem self.id)) None)
        (stringBuffer.append "Item does not exist.<br />"))
      (setv downloadItemsEntity (. (DownloadItemsEntityFactory.getInstance) (getDownloadItemsEntityInstance)))
      (setv vector (downloadItemsEntity.getForItem self.id self.downloadItemId))
      (when (= (vector.size) 0)
        (stringBuffer.append "DownloadItem does not exist.<br />"))
      (when (> (vector.size) 1)
        (stringBuffer.append "To Many DownloadItems exist.<br />"))
      (return (str stringBuffer))
      (except [e Exception]
        (return "Unkown Validation Error.<br />")))
    None)
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData import DownloadItemData
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity import DownloadItemsEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory import DownloadItemsEntityFactory
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

