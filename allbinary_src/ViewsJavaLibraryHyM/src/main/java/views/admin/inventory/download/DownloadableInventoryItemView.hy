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
(import org.allbinary.logic.communication.http.request.RequestMapInterface [RequestMapInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] DownloadableInventoryItemView [#* (java_bases HttpStoreComponentView RequestMapInterface)]
  (setv #^ int TYPE_ID 11)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "id" None))
    (. (vars self) (setdefault "itemInterface" None))
    (. (vars self) (setdefault "downloadableItem" None))
    (. (vars self) (setdefault "requestHashMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "itemInterface" (vars self))
      (setv self.itemInterface None))
    (when (not-in "downloadableItem" (vars self))
      (setv self.downloadableItem None))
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
    (return DownloadableInventoryItemView.TYPE_ID))
  (defn getFormData [self]
    (import org.allbinary.logic.communication.http.request.MultipartRequestParams [MultipartRequestParams])
    (self.setRequestHashMap (. (MultipartRequestParams self.request) (toHashMap)))
    (setv self.id (. (self.getRequestHashMap) (get self.basicItemData.ID)))
    None)
  (defn addDomNodeInterfaces [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemView [BasicItemView])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView [DownloadableItemView])
    (setv vector (BasicArrayListD))
    (when (is-not self.downloadableItem None)
      (vector.add (DownloadableItemView self.downloadableItem)))
    (self.addDomNodeInterface (BasicItemView self.itemInterface vector))
    None)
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
  (defn processFile [self #^ FileItem fileItem]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (setv fileName (fileItem.getName))
    (setv fullPath (self.getItemFilePath))
    (setv itemResourceFile (AbFile.createAbFile fullPath))
    (itemResourceFile.mkdir)
    (setv stringBuffer (StringMaker))
    (stringBuffer.append fullPath)
    (stringBuffer.append fileName)
    (self.logUtil.putF (+ "FileName: " (if (is-not fileName None) fileName "null")) self "processFile()")
    (setv file (AbFile.createAbFile (str stringBuffer)))
    (self.logUtil.putF (file.getPath) self "processFiles()")
    (file.createNewFile)
    (setv byteArray (fileItem.get))
    (. (FileUtil.getInstance) (write (ByteArrayInputStream byteArray) file))
    None)
  (defn unzip [self #^ FileItem fileItem]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.zip.ZipFileUtil [ZipFileUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.apache.commons.fileupload.FileItem [FileItem])
    (setv fileName (fileItem.getName))
    (setv fullPath (self.getItemFilePath))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append fullPath)
    (stringBuffer.append fileName)
    (self.logUtil.putF (+ "FileName: " (if (is-not fileName None) fileName "null")) self "unzip()")
    (setv file (AbFile.createAbFile (str stringBuffer)))
    (self.logUtil.putF (file.getPath) self "unzip()")
    (. (ZipFileUtil.getInstance) (unzip fullPath file fileName))
    None)
  (defn getItemFilePath [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
    (setv filePathData (FilePathData.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getWebappPath))
    (stringBuffer.append (storeFrontInterface.getCurrentHostNamePath))
    (stringBuffer.append (self.itemInterface.getCategory))
    (stringBuffer.appendchar filePathData.SEPARATORCHAR)
    (stringBuffer.append (self.itemInterface.getId))
    (stringBuffer.appendchar filePathData.SEPARATORCHAR)
    (stringBuffer.append (self.downloadableItem.getId))
    (stringBuffer.appendchar filePathData.SEPARATORCHAR)
    (return (str stringBuffer)))
  (defn setRequestHashMap [self #^ HashMap requestHashMap]
    (import java.util.HashMap [HashMap])
    (setv self.requestHashMap requestHashMap)
    None)
  (defn getRequestHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.requestHashMap))
  (defn getDownloadableItem [self]
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem [DownloadableItem])
    (return self.downloadableItem)))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemView import BasicItemView
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem import DownloadableItem
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView import DownloadableItemView
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.MultipartRequestParams import MultipartRequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.file.zip.ZipFileUtil import ZipFileUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.apache.commons.fileupload.FileItem import FileItem
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

