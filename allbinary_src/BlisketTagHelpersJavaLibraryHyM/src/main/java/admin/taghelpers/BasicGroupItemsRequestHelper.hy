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
(import datetime)
(import java.util.Calendar [Calendar])
(import admin.taghelpers.ModifyTable [ModifyTable])
(defclass [java_inherited_overloads] BasicGroupItemsRequestHelper [ModifyTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "id" None))
    (. (vars self) (setdefault "itemOne" None))
    (. (vars self) (setdefault "itemTwo" None))
    (. (vars self) (setdefault "itemThree" None))
    (. (vars self) (setdefault "itemFour" None))
    (. (vars self) (setdefault "itemFive" None))
    (. (vars self) (setdefault "itemSix" None))
    (. (vars self) (setdefault "itemSeven" None))
    (. (vars self) (setdefault "itemEight" None))
    (. (vars self) (setdefault "itemNine" None))
    (. (vars self) (setdefault "itemTen" None))
    (. (vars self) (setdefault "timeEntered" None))
    (. (vars self) (setdefault "lastModified" None))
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
    (when (not-in "itemOne" (vars self))
      (setv self.itemOne None))
    (when (not-in "itemTwo" (vars self))
      (setv self.itemTwo None))
    (when (not-in "itemThree" (vars self))
      (setv self.itemThree None))
    (when (not-in "itemFour" (vars self))
      (setv self.itemFour None))
    (when (not-in "itemFive" (vars self))
      (setv self.itemFive None))
    (when (not-in "itemSix" (vars self))
      (setv self.itemSix None))
    (when (not-in "itemSeven" (vars self))
      (setv self.itemSeven None))
    (when (not-in "itemEight" (vars self))
      (setv self.itemEight None))
    (when (not-in "itemNine" (vars self))
      (setv self.itemNine None))
    (when (not-in "itemTen" (vars self))
      (setv self.itemTen None))
    (when (not-in "timeEntered" (vars self))
      (setv self.timeEntered None))
    (when (not-in "lastModified" (vars self))
      (setv self.lastModified None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.request (pageContext.getRequest))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData [BasicGroupItemData])
    (setv self.id (self.request.getParameter self.basicItemData.ID))
    (setv self.itemOne (self.request.getParameter BasicGroupItemData.ITEM_ONE))
    (setv self.itemTwo (self.request.getParameter BasicGroupItemData.ITEM_TWO))
    (setv self.itemThree (self.request.getParameter BasicGroupItemData.ITEM_THREE))
    (setv self.itemFour (self.request.getParameter BasicGroupItemData.ITEM_FOUR))
    (setv self.itemFive (self.request.getParameter BasicGroupItemData.ITEM_FIVE))
    (setv self.itemSix (self.request.getParameter BasicGroupItemData.ITEM_SIX))
    (setv self.itemSeven (self.request.getParameter BasicGroupItemData.ITEM_SEVEN))
    (setv self.itemEight (self.request.getParameter BasicGroupItemData.ITEM_EIGHT))
    (setv self.itemNine (self.request.getParameter BasicGroupItemData.ITEM_NINE))
    (setv self.itemTen (self.request.getParameter BasicGroupItemData.ITEM_TEN))
    (setv self.timeEntered (self.request.getParameter (. (EntryData.getInstance) TIMECREATED)))
    (setv self.lastModified (self.request.getParameter (. (EntryData.getInstance) LASTMODIFIED)))
    None)
  (defn getHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData [BasicGroupItemData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv values (. (StdUtil.getInstance) (createHashMap)))
    (values.put self.basicItemData.ID self.id)
    (values.put BasicGroupItemData.ITEM_ONE self.itemOne)
    (values.put BasicGroupItemData.ITEM_TWO self.itemTwo)
    (values.put BasicGroupItemData.ITEM_THREE self.itemThree)
    (values.put BasicGroupItemData.ITEM_FOUR self.itemFour)
    (values.put BasicGroupItemData.ITEM_FIVE self.itemFive)
    (values.put BasicGroupItemData.ITEM_SIX self.itemSix)
    (values.put BasicGroupItemData.ITEM_SEVEN self.itemSeven)
    (values.put BasicGroupItemData.ITEM_EIGHT self.itemEight)
    (values.put BasicGroupItemData.ITEM_NINE self.itemNine)
    (values.put BasicGroupItemData.ITEM_TEN self.itemTen)
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return values))
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory [BasicGroupItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (setv values (BasicArrayListD))
      (values.add self.id)
      (values.add self.itemOne)
      (values.add self.itemTwo)
      (values.add self.itemThree)
      (values.add self.itemFour)
      (values.add self.itemFive)
      (values.add self.itemSix)
      (values.add self.itemSeven)
      (values.add self.itemEight)
      (values.add self.itemNine)
      (values.add self.itemTen)
      (values.add time)
      (values.add time)
      (. (BasicGroupItemsEntityFactory.getInstance) (getBasicGroupItemsEntityInstance) (insert values))
      (setv success (+ "Successfully inserted " (if (is-not self.id None) self.id "null") " into items table"))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "insert()"))
      (return success)
      (except [e Exception]
        (setv error (+ "Failed to insert " (if (is-not self.id None) self.id "null") " into items table"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "inserts()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory [BasicGroupItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (. (BasicGroupItemsEntityFactory.getInstance) (getBasicGroupItemsEntityInstance) (delete self.id))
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
    (import org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory [BasicGroupItemsEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Update Pricing Successful")
      (setv values (self.getHashMap))
      (. (BasicGroupItemsEntityFactory.getInstance) (getBasicGroupItemsEntityInstance) (update values))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF (str (. (StringMaker) (append self.id) (append (. (CommonSeps.getInstance) SPACE)) (append success))) self "update()"))
      (return success)
      (except [e Exception]
        (setv error (+ "Failed to update: " (if (is-not self.id None) self.id "null")))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData import BasicGroupItemData
; from org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory import BasicGroupItemsEntityFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

