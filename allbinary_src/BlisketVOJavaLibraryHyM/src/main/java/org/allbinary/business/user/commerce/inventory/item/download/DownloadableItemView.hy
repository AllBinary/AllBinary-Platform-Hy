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
(import datetime)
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
  (defn __init__ [self downloadableItem]
    (__class__._init_fields self)
    (setv self.downloadableItem downloadableItem)
    None)
  (defn toXmlNode [self document]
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
    (setv calendar (datetime.datetime.now))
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
    (hashMap.put DownloadItemData.VALID_TIME_YEARS (str (- yearDelta year)))
    (hashMap.put DownloadItemData.VALID_TIME_MONTHS (str (- monthDelta month)))
    (hashMap.put DownloadItemData.VALID_TIME_DAYS (str (- dayDelta day)))
    (hashMap.put DownloadItemData.VALID_TIME_HOURS (str (- hourDelta hour)))
    (hashMap.put DownloadItemData.VALID_TIME_MINUTES (str (- minuteDelta minute)))
    (hashMap.put DownloadItemData.VALID_TIME_SECONDS (str (- secondDelta second)))
    (setv keySet (hashMap.keySet))
    (setv node (document.createElement DownloadItemData.NAME))
    (setv stringUtil (StringUtil.getInstance))
    (setv nameArray (keySet.toArray))
    (setv size (len nameArray))
    (for [index (range 0 size)]
      (setv name (get nameArray index))
      (setv value (hashMap.get name))
      (setv value (stringUtil.getNonNull value))
      (node.appendChild (ModDomHelper.createNameValueNodes document name value)))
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
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.util.Calendar [Calendar])

