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
(defclass [java_inherited_overloads] PermissionItemsRequestHelper [ModifyTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "id" None))
    (. (vars self) (setdefault "enabled" None))
    (. (vars self) (setdefault "number" None))
    (. (vars self) (setdefault "who" None))
    (. (vars self) (setdefault "what" None))
    (. (vars self) (setdefault "type_" None))
    (. (vars self) (setdefault "remoteAddr" None))
    (. (vars self) (setdefault "startTime" None))
    (. (vars self) (setdefault "endTime" None))
    (. (vars self) (setdefault "price" None))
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
    (when (not-in "enabled" (vars self))
      (setv self.enabled None))
    (when (not-in "number" (vars self))
      (setv self.number None))
    (when (not-in "who" (vars self))
      (setv self.who None))
    (when (not-in "what" (vars self))
      (setv self.what None))
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    (when (not-in "remoteAddr" (vars self))
      (setv self.remoteAddr None))
    (when (not-in "startTime" (vars self))
      (setv self.startTime None))
    (when (not-in "endTime" (vars self))
      (setv self.endTime None))
    (when (not-in "price" (vars self))
      (setv self.price None))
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
    (import org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData [PermissionItemData])
    (setv self.id (self.request.getParameter self.basicItemData.ID))
    (setv self.number (self.request.getParameter self.basicItemData.NUMBER))
    (setv self.enabled (self.request.getParameter (. (EntryData.getInstance) ENABLE)))
    (setv self.who (self.request.getParameter PermissionItemData.WHO))
    (setv self.what (self.request.getParameter PermissionItemData.WHAT))
    (setv self.type_ (self.request.getParameter PermissionItemData.TYPE))
    (setv self.remoteAddr (self.request.getParameter PermissionItemData.REMOTE_ADDR))
    (setv self.startTime (self.request.getParameter PermissionItemData.START_TIME))
    (setv self.endTime (self.request.getParameter PermissionItemData.END_TIME))
    (setv self.price (self.request.getParameter self.basicItemData.PRICE))
    (setv self.timeEntered (self.request.getParameter (. (EntryData.getInstance) TIMECREATED)))
    (setv self.lastModified (self.request.getParameter (. (EntryData.getInstance) LASTMODIFIED)))
    None)
  (defn getHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData [PermissionItemData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv values (. (StdUtil.getInstance) (createHashMap)))
    (values.put self.basicItemData.ID self.id)
    (values.put self.basicItemData.NUMBER self.number)
    (values.put (. (EntryData.getInstance) ENABLE) self.enabled)
    (values.put PermissionItemData.WHO self.who)
    (values.put PermissionItemData.WHAT self.what)
    (values.put PermissionItemData.TYPE self.type_)
    (values.put PermissionItemData.REMOTE_ADDR self.remoteAddr)
    (values.put PermissionItemData.START_TIME self.startTime)
    (values.put PermissionItemData.END_TIME self.endTime)
    (values.put self.basicItemData.PRICE self.price)
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return values))
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory [PermissionItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv calendar (Calendar.getInstance))
      (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
      (setv values (BasicArrayListD))
      (values.add self.id)
      (values.add self.number)
      (values.add self.enabled)
      (values.add self.who)
      (values.add self.what)
      (values.add self.type_)
      (values.add self.remoteAddr)
      (values.add self.startTime)
      (values.add self.endTime)
      (values.add self.price)
      (values.add time)
      (values.add time)
      (. (PermissionItemsEntityFactory.getInstance) (getPermissionItemsEntityInstance) (insert values))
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
    (import org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory [PermissionItemsEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (. (PermissionItemsEntityFactory.getInstance) (getPermissionItemsEntityInstance) (delete self.id))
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
    (import org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory [PermissionItemsEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Update Pricing Successful")
      (setv values (self.getHashMap))
      (. (PermissionItemsEntityFactory.getInstance) (getPermissionItemsEntityInstance) (update values))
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
; from org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData import PermissionItemData
; from org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory import PermissionItemsEntityFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

