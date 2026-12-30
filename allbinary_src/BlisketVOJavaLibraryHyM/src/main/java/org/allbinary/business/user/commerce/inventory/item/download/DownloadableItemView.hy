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
; package org.allbinary.business.user.commerce.inventory.item.download
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import datetime)
(import java.util.Calendar [Calendar])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass DownloadableItemView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "downloadableItem" (vars self))
      (setv self.downloadableItem None))
    None)
  (defn __init__ [self #^ DownloadableItem downloadableItem]
    (__class__._init_fields self)
    (setv self.downloadableItem downloadableItem)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF self.commonStrings.START self "toXmlNode"))
    (setv hashMap (self.downloadableItem.toHashMap))
    (setv totalTime (int (self.downloadableItem.getValidTime)))
    (setv calendar (Calendar.getInstance))
    (setv year (calendar.get Calendar.YEAR))
    (setv month (calendar.get Calendar.MONTH))
    (setv day (calendar.get Calendar.DAY_OF_MONTH))
    (setv hour (calendar.get Calendar.HOUR))
    (setv minute (calendar.get Calendar.MINUTE))
    (setv second (calendar.get Calendar.SECOND))
    (calendar.setTimeInMillis (+ (calendar.getTimeInMillis) totalTime))
    (setv yearDelta (calendar.get Calendar.YEAR))
    (setv monthDelta (calendar.get Calendar.MONTH))
    (setv dayDelta (calendar.get Calendar.DAY_OF_MONTH))
    (setv hourDelta (calendar.get Calendar.HOUR))
    (setv minuteDelta (calendar.get Calendar.MINUTE))
    (setv secondDelta (calendar.get Calendar.SECOND))
    (hashMap.put DownloadItemData.VALID_TIME_YEARS (if (and (<= (setx _jw (- yearDelta year)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (hashMap.put DownloadItemData.VALID_TIME_MONTHS (if (and (<= (setx _jw (- monthDelta month)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (hashMap.put DownloadItemData.VALID_TIME_DAYS (if (and (<= (setx _jw (- dayDelta day)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (hashMap.put DownloadItemData.VALID_TIME_HOURS (if (and (<= (setx _jw (- hourDelta hour)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (hashMap.put DownloadItemData.VALID_TIME_MINUTES (if (and (<= (setx _jw (- minuteDelta minute)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (hashMap.put DownloadItemData.VALID_TIME_SECONDS (if (and (<= (setx _jw (- secondDelta second)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv keySet (hashMap.keySet))
    (setv node (document.createElement DownloadItemData.NAME))
    (setv stringUtil (StringUtil.getInstance))
    (setv nameArray (keySet.toArray))
    (setv size (len nameArray))
    (for [index (range 0 size)]
      (setv name (get nameArray index))
      (setv value (hashMap.get name))
      (setv value (stringUtil.getNonNull value))
      (node.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document name value)))
    (return node))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn view [self]
    (return None)))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

