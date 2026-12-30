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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import admin.taghelpers.ModifyTable [ModifyTable])
(defclass [java_inherited_overloads] InventoryRequestHelper [ModifyTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "itemInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "itemInterface" (vars self))
      (setv self.itemInterface None))
    None)
  (defn __init__ [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import admin.taghelpers.InventoryItemViewParentTagHelper [InventoryItemViewParentTagHelper])
    (import java.util.HashMap [HashMap])
    (import admin.tags.AbTagData [AbTagData])
    (import tags.HelperTag [HelperTag])
    (import views.admin.inventory.InventoryItemView [InventoryItemView])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv inventoryTag (propertiesHashMap.get AbTagData.PARENT))
    (setv itemView (. (InventoryItemViewParentTagHelper.getInstance) (getInventoryItemView inventoryTag)))
    (setv self.itemInterface (itemView.getItemInterface))
    None)
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv dataMappingInterface (self.getItemInterface))
      (setv values (dataMappingInterface.toVector))
      (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance) (insert values))
      (setv success "Successfully Added Product")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "insert()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add item to Inventory")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "insert()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv dataMappingInterface (self.getItemInterface))
      (setv id (dataMappingInterface.getKey))
      (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance) (deleteWhere self.basicItemData.ID id))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Successfully Removed the item with ")
      (stringBuffer.append self.basicItemData.ID)
      (stringBuffer.append "=")
      (stringBuffer.append id)
      (stringBuffer.append " from to the Inventory table")
      (setv success (str stringBuffer))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self self.tagStrings.DO_START_TAG))
      (return success)
      (except [e Exception]
        (setv error "Failed to remove item with from Inventory")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.tagStrings.DO_START_TAG e))
        (return error)))
    None)
  (defn update [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.delete)
      (self.insert)
      (setv success "Item Successfully Updated")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "update()"))
      (return success)
      (except [e Exception]
        (setv error "Failed To Update Item")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None)
  (defn getItemInterface [self]
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (return self.itemInterface)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from admin.tags.AbTagData import AbTagData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.data.tables.TableMappingInterface import TableMappingInterface
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from tags.HelperTag import HelperTag
; from views.admin.inventory.InventoryItemView import InventoryItemView
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

