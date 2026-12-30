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
(defclass [java_inherited_overloads] BasicOptionItemsRequestHelper [ModifyTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "id" None))
    (. (vars self) (setdefault "optionOneTitle" None))
    (. (vars self) (setdefault "defaultOptionItem" None))
    (. (vars self) (setdefault "defaultOptionValue" None))
    (. (vars self) (setdefault "optionItem" None))
    (. (vars self) (setdefault "optionValue" None))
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
    (when (not-in "optionOneTitle" (vars self))
      (setv self.optionOneTitle None))
    (when (not-in "defaultOptionItem" (vars self))
      (setv self.defaultOptionItem None))
    (when (not-in "defaultOptionValue" (vars self))
      (setv self.defaultOptionValue None))
    (when (not-in "optionItem" (vars self))
      (setv self.optionItem None))
    (when (not-in "optionValue" (vars self))
      (setv self.optionValue None))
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
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData [BasicOptionItemData])
    (setv self.optionItem (BasicArrayListD))
    (setv self.optionValue (BasicArrayListD))
    (setv self.id (self.request.getParameter self.basicItemData.ID))
    (setv self.optionOneTitle (self.request.getParameter BasicOptionItemData.OPTION_ONE_TITLE))
    (setv self.defaultOptionItem (self.request.getParameter BasicOptionItemData.DEFAULT_OPTION_ITEM))
    (setv self.defaultOptionValue (self.request.getParameter BasicOptionItemData.DEFAULT_OPTION_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_ONE_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_ONE_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_TWO_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_TWO_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_THREE_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_THREE_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_FOUR_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_FOUR_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_FIVE_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_FIVE_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_SIX_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_SIX_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_SEVEN_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_SEVEN_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_EIGHT_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_EIGHT_VALUE))
    (self.optionItem.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_NINE_ITEM))
    (self.optionValue.add (self.request.getParameter BasicOptionItemData.OPTION_ONE_NINE_VALUE))
    (setv self.timeEntered (self.request.getParameter (. (EntryData.getInstance) TIMECREATED)))
    (setv self.lastModified (self.request.getParameter (. (EntryData.getInstance) LASTMODIFIED)))
    None)
  (defn getHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData [BasicOptionItemData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv values (. (StdUtil.getInstance) (createHashMap)))
    (values.put self.basicItemData.ID self.id)
    (values.put BasicOptionItemData.OPTION_ONE_ONE_ITEM (self.optionItem.get 0))
    (values.put BasicOptionItemData.OPTION_ONE_ONE_VALUE (self.optionValue.get 0))
    (values.put BasicOptionItemData.OPTION_ONE_TWO_ITEM (self.optionItem.get 1))
    (values.put BasicOptionItemData.OPTION_ONE_TWO_VALUE (self.optionValue.get 1))
    (values.put BasicOptionItemData.OPTION_ONE_THREE_ITEM (self.optionItem.get 2))
    (values.put BasicOptionItemData.OPTION_ONE_THREE_VALUE (self.optionValue.get 2))
    (values.put BasicOptionItemData.OPTION_ONE_FOUR_ITEM (self.optionItem.get 3))
    (values.put BasicOptionItemData.OPTION_ONE_FOUR_VALUE (self.optionValue.get 3))
    (values.put BasicOptionItemData.OPTION_ONE_FIVE_ITEM (self.optionItem.get 4))
    (values.put BasicOptionItemData.OPTION_ONE_FIVE_VALUE (self.optionValue.get 4))
    (values.put BasicOptionItemData.OPTION_ONE_SIX_ITEM (self.optionItem.get 5))
    (values.put BasicOptionItemData.OPTION_ONE_SIX_VALUE (self.optionValue.get 5))
    (values.put BasicOptionItemData.OPTION_ONE_SEVEN_ITEM (self.optionItem.get 6))
    (values.put BasicOptionItemData.OPTION_ONE_SEVEN_VALUE (self.optionValue.get 6))
    (values.put BasicOptionItemData.OPTION_ONE_EIGHT_ITEM (self.optionItem.get 7))
    (values.put BasicOptionItemData.OPTION_ONE_EIGHT_VALUE (self.optionValue.get 7))
    (values.put BasicOptionItemData.OPTION_ONE_NINE_ITEM (self.optionItem.get 8))
    (values.put BasicOptionItemData.OPTION_ONE_NINE_VALUE (self.optionValue.get 8))
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return values))
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory [BasicOptionItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (setv values (BasicArrayListD))
      (values.add self.id)
      (setv size (self.optionValue.size))
      (for [index (range 0 size)]
        (values.add (self.optionValue.get index))
        (values.add (self.optionItem.get index)))
      (values.add time)
      (values.add time)
      (. (BasicOptionItemsEntityFactory.getInstance) (getBasicOptionItemsEntityInstance) (insert values))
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
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory [BasicOptionItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (. (BasicOptionItemsEntityFactory.getInstance) (getBasicOptionItemsEntityInstance) (delete self.id))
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
    (import org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory [BasicOptionItemsEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Update Pricing Successful")
      (setv values (self.getHashMap))
      (. (BasicOptionItemsEntityFactory.getInstance) (getBasicOptionItemsEntityInstance) (update values))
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
; from org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData import BasicOptionItemData
; from org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory import BasicOptionItemsEntityFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

