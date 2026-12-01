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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import admin.taghelpers.ModifyTable [ModifyTable])
(defclass [java_inherited_overloads] DownloadItemsRequestHelper [ModifyTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "downloadableItem" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "downloadableItem" (vars self))
      (setv self.downloadableItem None))
    None)
  (defn __init__ [self hashMap pageContext]
    (__class__._java_defaults self)
    (import admin.taghelpers.InventoryItemViewParentTagHelper [InventoryItemViewParentTagHelper])
    (import java.util.HashMap [HashMap])
    (import admin.tags.AbTagData [AbTagData])
    (import tags.HelperTag [HelperTag])
    (import views.admin.inventory.download.DownloadableInventoryItemView [DownloadableInventoryItemView])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv inventoryTag (hashMap.get AbTagData.PARENT))
    (setv inventoryItemViewParentTagHelper (InventoryItemViewParentTagHelper.getInstance))
    (setv downloadableInventoryItemView (inventoryItemViewParentTagHelper.getDownloadableInventoryItemView inventoryTag))
    (setv self.downloadableItem (downloadableInventoryItemView.getDownloadableItem))
    None)
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory [DownloadItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv vector (self.downloadableItem.toVector))
      (. (DownloadItemsEntityFactory.getInstance) (getDownloadItemsEntityInstance) (insert vector))
      (setv success (+ "Successfully inserted " (str (self.downloadableItem.getId)) " into downloaditems table"))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "insert()"))
      (return success)
      (except [e Exception]
        (setv error (+ "Failed to insert " (str (self.downloadableItem.getId)) " into downloaditems table"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "inserts()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory [DownloadItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (. (DownloadItemsEntityFactory.getInstance) (getDownloadItemsEntityInstance) (delete (self.downloadableItem.getId)))
      (setv success "Successfully deleted")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to delete")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
        (return error)))
    None)
  (defn update [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory [DownloadItemsEntityFactory])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Update Successful")
      (setv values (self.downloadableItem.toHashMap))
      (. (DownloadItemsEntityFactory.getInstance) (getDownloadItemsEntityInstance) (update values))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF (+ (str (+ (self.downloadableItem.getId) (. (CommonSeps.getInstance) SPACE))) success) self "update()"))
      (return success)
      (except [e Exception]
        (setv error (+ "Failed to update: " (str (self.downloadableItem.getId))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from admin.tags.AbTagData import AbTagData
; from org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem import DownloadableItem
; from org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory import DownloadItemsEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from tags.HelperTag import HelperTag
; from views.admin.inventory.download.DownloadableInventoryItemView import DownloadableInventoryItemView
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

