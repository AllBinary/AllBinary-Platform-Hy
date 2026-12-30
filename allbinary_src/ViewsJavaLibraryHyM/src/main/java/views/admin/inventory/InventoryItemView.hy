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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.http.request.RequestMapInterface [RequestMapInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] InventoryItemView [#* (java_bases HttpStoreComponentView RequestMapInterface)]
  (setv #^ int TYPE_ID 10)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "imageFileName" None))
    (. (vars self) (setdefault "mediaData" None))
    (. (vars self) (setdefault "itemInterface" None))
    (. (vars self) (setdefault "downloadableItemVector" None))
    (. (vars self) (setdefault "requestHashMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "imageFileName" (vars self))
      (setv self.imageFileName None))
    (when (not-in "mediaData" (vars self))
      (setv self.mediaData None))
    (when (not-in "itemInterface" (vars self))
      (setv self.itemInterface None))
    (when (not-in "downloadableItemVector" (vars self))
      (setv self.downloadableItemVector None))
    (when (not-in "requestHashMap" (vars self))
      (setv self.requestHashMap None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args))
    None)
  (defn _constructor1 [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.request (. (self.getPageContext) (getRequest)))
    (self.getFormData)
    None)
  (defn _constructor2 [self #^ TransformInfoInterface transformInfoInterface #^ str empty]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.request (. (self.getPageContext) (getRequest)))
    None)
  (defn getTypeId [self]
    (return InventoryItemView.TYPE_ID))
  (defn getFormData [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItem [BasicItem])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil [HttpFileUploadUtil])
    (import org.allbinary.logic.communication.http.request.HttpRequestUtil [HttpRequestUtil])
    (import org.allbinary.logic.communication.http.request.MultipartRequestParams [MultipartRequestParams])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.io.path.PathUtil [PathUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.media.MediaData [MediaData])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (self.setRequestHashMap (. (MultipartRequestParams self.request) (toHashMap)))
    (setv imageFileItemObject (. (self.getRequestHashMap) (get self.basicItemData.IMAGE)))
    (when (. (HttpFileUploadUtil.getInstance) (isValid imageFileItemObject))
      (setv fileItem imageFileItemObject)
      (when (and (is-not fileItem None) (> (fileItem.getSize) 1))
        (setv self.imageFileName (. (HttpRequestUtil.getInstance) (generateFileName (fileItem.getName))))
        (setv pathData (AbPathData.getInstance))
        (setv pathUtil (PathUtil.getInstance))
        (setv self.mediaData (MediaData.get (pathData.getExtension self.imageFileName)))
        (setv self.imageFileName (pathUtil.getWithoutExtension self.imageFileName))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Uploaded File Data: ")
          (stringBuffer.append self.imageFileName)
          (stringBuffer.append " Extension: ")
          (stringBuffer.append (self.mediaData.getName))
          (self.logUtil.putF (str stringBuffer) self "getFormData()"))))
    (setv self.itemInterface (BasicItem (self.getRequestHashMap)))
    None)
  (defn addDomNodeInterfaces [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemView [BasicItemView])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem [DownloadableItem])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView [DownloadableItemView])
    (setv vector (BasicArrayListD))
    (setv downloadableItem None)
    (setv size (self.downloadableItemVector.size))
    (for [index (range 0 size)]
      (setv downloadableItem (self.downloadableItemVector.get index))
      (vector.add (DownloadableItemView downloadableItem)))
    (self.addDomNodeInterface (BasicItemView self.itemInterface vector))
    None)
  (defn getItemInterface [self]
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (return self.itemInterface))
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.addDomNodeInterfaces)
      (return (java_super_call (super) "view"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (defn processImageFiles [self]
    (import views.admin.inventory.InventoryUploadMediaUtil [InventoryUploadMediaUtil])
    (import java.util.Set [Set])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (setv set (. (self.getRequestHashMap) (keySet)))
    (setv fieldNameArray (set.toArray))
    (setv size (len fieldNameArray))
    (for [index (range 0 size)]
      (setv fieldName (get fieldNameArray index))
      (when (= (java_compare_to fieldName self.basicItemData.IMAGE) 0)
        (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
        (setv inventoryUploadMediaUtil (InventoryUploadMediaUtil storeFrontInterface self.itemInterface))
        (setv fileItem (. (self.getRequestHashMap) (get self.basicItemData.IMAGE)))
        (setv self.itemInterface (inventoryUploadMediaUtil.saveFiles (fileItem.get) self.imageFileName self.mediaData))))
    None)
  (defn setRequestHashMap [self #^ HashMap requestHashMap]
    (import java.util.HashMap [HashMap])
    (setv self.requestHashMap requestHashMap)
    None)
  (defn getRequestHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.requestHashMap)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.BasicItem import BasicItem
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemView import BasicItemView
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem import DownloadableItem
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView import DownloadableItemView
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil import HttpFileUploadUtil
; from org.allbinary.logic.communication.http.request.HttpRequestUtil import HttpRequestUtil
; from org.allbinary.logic.communication.http.request.MultipartRequestParams import MultipartRequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.io.path.PathUtil import PathUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.media.MediaData import MediaData
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

