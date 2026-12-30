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
; package org.allbinary.business.user.commerce.inventory.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import datetime)
(import java.util.Calendar [Calendar])
(import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
(defclass BasicItem [ItemInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "itemId" (vars self))
      (setv self.itemId None))
    (when (not-in "number" (vars self))
      (setv self.number None))
    (when (not-in "inBaskets" (vars self))
      (setv self.inBaskets None))
    (when (not-in "weight" (vars self))
      (setv self.weight None))
    (when (not-in "enabled" (vars self))
      (setv self.enabled None))
    (when (not-in "newOrUsed" (vars self))
      (setv self.newOrUsed None))
    (when (not-in "summary" (vars self))
      (setv self.summary None))
    (when (not-in "distributor" (vars self))
      (setv self.distributor None))
    (when (not-in "idUsedByDistributor" (vars self))
      (setv self.idUsedByDistributor None))
    (when (not-in "producedBy" (vars self))
      (setv self.producedBy None))
    (when (not-in "productionDate" (vars self))
      (setv self.productionDate None))
    (when (not-in "startProductionDate" (vars self))
      (setv self.startProductionDate None))
    (when (not-in "description" (vars self))
      (setv self.description None))
    (when (not-in "keywords" (vars self))
      (setv self.keywords None))
    (when (not-in "category" (vars self))
      (setv self.category None))
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    (when (not-in "smallImage" (vars self))
      (setv self.smallImage None))
    (when (not-in "mediumImage" (vars self))
      (setv self.mediumImage None))
    (when (not-in "largeImage" (vars self))
      (setv self.largeImage None))
    (when (not-in "price" (vars self))
      (setv self.price None))
    (when (not-in "comment" (vars self))
      (setv self.comment None))
    (when (not-in "customs" (vars self))
      (setv self.customs None))
    (when (not-in "downloads" (vars self))
      (setv self.downloads None))
    (when (not-in "groups" (vars self))
      (setv self.groups None))
    (when (not-in "options" (vars self))
      (setv self.options None))
    (when (not-in "permissions" (vars self))
      (setv self.permissions None))
    (when (not-in "specials" (vars self))
      (setv self.specials None))
    (when (not-in "downloadable" (vars self))
      (setv self.downloadable False))
    (when (not-in "timeEntered" (vars self))
      (setv self.timeEntered None))
    (when (not-in "lastModified" (vars self))
      (setv self.lastModified None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self #^ HashMap itemHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF self.commonStrings.START self "Constructor(HashMap)"))
    (setv self.itemId (itemHashMap.get self.basicItemData.ID))
    (setv self.number (itemHashMap.get self.basicItemData.NUMBER))
    (setv self.inBaskets (itemHashMap.get self.basicItemData.INBASKETS))
    (setv self.weight (itemHashMap.get self.basicItemData.WEIGHT))
    (setv self.enabled (itemHashMap.get (. (EntryData.getInstance) ENABLE)))
    (setv self.newOrUsed (itemHashMap.get self.basicItemData.NEWORUSED))
    (setv self.summary (itemHashMap.get self.basicItemData.SUMMARY))
    (setv self.distributor (itemHashMap.get self.basicItemData.DISTRIBUTOR))
    (setv self.idUsedByDistributor (itemHashMap.get self.basicItemData.IDUSEDBYDISTRIBUTOR))
    (setv self.producedBy (itemHashMap.get self.basicItemData.PRODUCEDBY))
    (setv self.productionDate (itemHashMap.get self.basicItemData.PRODUCTIONDATE))
    (setv self.startProductionDate (itemHashMap.get self.basicItemData.STARTPRODUCTIONDATE))
    (setv self.description (itemHashMap.get self.basicItemData.DESCRIPTION))
    (setv self.keywords (itemHashMap.get self.basicItemData.KEYWORDS))
    (setv self.category (itemHashMap.get self.basicItemData.CATEGORY))
    (setv self.type_ (itemHashMap.get self.basicItemData.TYPE))
    (setv self.smallImage (itemHashMap.get self.basicItemData.SMALLIMAGE))
    (setv self.mediumImage (itemHashMap.get self.basicItemData.MEDIUMIMAGE))
    (setv self.largeImage (itemHashMap.get self.basicItemData.LARGEIMAGE))
    (setv self.timeEntered (itemHashMap.get (. (EntryData.getInstance) TIMECREATED)))
    (setv self.lastModified (itemHashMap.get (. (EntryData.getInstance) LASTMODIFIED)))
    (setv self.price (Money (itemHashMap.get self.basicItemData.PRICE)))
    (setv self.comment (itemHashMap.get self.basicItemData.COMMENT))
    (setv self.customs (itemHashMap.get self.basicItemData.CUSTOMS))
    (self.setDownloads (itemHashMap.get self.basicItemData.DOWNLOADS))
    (setv self.groups (itemHashMap.get self.basicItemData.GROUPS))
    (setv self.options (itemHashMap.get self.basicItemData.OPTIONS))
    (setv self.permissions (itemHashMap.get self.basicItemData.PERMISSIONS))
    (setv self.specials (itemHashMap.get self.basicItemData.SPECIALS))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.data.generator.ProductIdGenerator [ProductIdGenerator])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR))
    (setv EMPTY (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.itemId (. (ProductIdGenerator) (getNext)))
    (setv self.number (. (CommonPhoneStrings.getInstance) ZERO))
    (setv self.inBaskets EMPTY)
    (setv self.weight EMPTY)
    (setv self.enabled EMPTY)
    (setv self.newOrUsed EMPTY)
    (setv self.summary EMPTY)
    (setv self.distributor EMPTY)
    (setv self.idUsedByDistributor EMPTY)
    (setv self.producedBy EMPTY)
    (setv self.productionDate EMPTY)
    (setv self.startProductionDate EMPTY)
    (setv self.description EMPTY)
    (setv self.keywords EMPTY)
    (setv self.category EMPTY)
    (setv self.type_ EMPTY)
    (setv self.smallImage EMPTY)
    (setv self.mediumImage EMPTY)
    (setv self.largeImage EMPTY)
    (setv self.timeEntered EMPTY)
    (setv self.lastModified EMPTY)
    (setv self.price (Money))
    (setv self.comment EMPTY)
    (setv self.customs EMPTY)
    (self.setDownloads EMPTY)
    (setv self.groups EMPTY)
    (setv self.options EMPTY)
    (setv self.permissions EMPTY)
    (setv self.specials EMPTY)
    None)
  (defn setId [self #^ str itemId]
    (setv self.itemId itemId)
    None)
  (defn setNumber [self #^ str number]
    (setv self.number number)
    None)
  (defn setInBaskets [self #^ str value]
    (setv self.inBaskets value)
    None)
  (defn setWeight [self #^ str value]
    (setv self.weight value)
    None)
  (defn setNewOrUsed [self #^ str value]
    (setv self.newOrUsed value)
    None)
  (defn setSummary [self #^ str value]
    (setv self.summary value)
    None)
  (defn setDistributor [self #^ str value]
    (setv self.distributor value)
    None)
  (defn setIdUsedByDistributor [self #^ str value]
    (setv self.idUsedByDistributor value)
    None)
  (defn setProducedBy [self #^ str value]
    (setv self.producedBy value)
    None)
  (defn setProductionDate [self #^ str value]
    (setv self.productionDate value)
    None)
  (defn setStartProductionDate [self #^ str value]
    (setv self.startProductionDate value)
    None)
  (defn setDescription [self #^ str value]
    (setv self.description value)
    None)
  (defn setKeywords [self #^ str value]
    (setv self.keywords value)
    None)
  (defn setCategory [self #^ str value]
    (setv self.category value)
    None)
  (defn setType [self #^ str value]
    (setv self.type_ value)
    None)
  (defn setSmallImage [self #^ str value]
    (setv self.smallImage value)
    None)
  (defn setMediumImage [self #^ str value]
    (setv self.mediumImage value)
    None)
  (defn setLargeImage [self #^ str value]
    (setv self.largeImage value)
    None)
  (defn setTimeEntered [self #^ str value]
    (setv self.timeEntered value)
    None)
  (defn setLastModified [self #^ str value]
    (setv self.lastModified value)
    None)
  (defn setPrice [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv self.price value)
    None)
  (defn setComment [self #^ str value]
    (setv self.comment value)
    None)
  (defn setCustoms [self #^ str value]
    (setv self.customs value)
    None)
  (defn setDownloads [self #^ str value]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv self.downloads value)
    (when (not (. (StringValidationUtil.getInstance) (isEmpty self.downloads)))
      (setv downloadInteger (int self.downloads))
      (when (!= (int downloadInteger) 0)
        (self.setDownloadable True)))
    None)
  (defn setGroups [self #^ str value]
    (setv self.groups value)
    None)
  (defn setOptions [self #^ str value]
    (setv self.options value)
    None)
  (defn setPermissions [self #^ str value]
    (setv self.permissions value)
    None)
  (defn setSpecials [self #^ str value]
    (setv self.specials value)
    None)
  (defn setEnabled [self #^ str value]
    (setv self.enabled value)
    None)
  (defn getId [self]
    (return self.itemId))
  (defn getNumber [self]
    (return self.number))
  (defn getInBaskets [self]
    (return self.inBaskets))
  (defn getWeight [self]
    (return self.weight))
  (defn getNewOrUsed [self]
    (return self.newOrUsed))
  (defn getSummary [self]
    (return self.summary))
  (defn getDistributor [self]
    (return self.distributor))
  (defn getIdUsedByDistributor [self]
    (return self.idUsedByDistributor))
  (defn getProducedBy [self]
    (return self.producedBy))
  (defn getProductionDate [self]
    (return self.productionDate))
  (defn getStartProductionDate [self]
    (return self.startProductionDate))
  (defn getDescription [self]
    (return self.description))
  (defn getKeywords [self]
    (return self.keywords))
  (defn getCategory [self]
    (return self.category))
  (defn getType [self]
    (return self.type_))
  (defn getSmallImage [self]
    (return self.smallImage))
  (defn getMediumImage [self]
    (return self.mediumImage))
  (defn getLargeImage [self]
    (return self.largeImage))
  (defn getTimeEntered [self]
    (return self.timeEntered))
  (defn getLastModified [self]
    (return self.lastModified))
  (defn getPrice [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.price))
  (defn getComment [self]
    (return self.comment))
  (defn getCustoms [self]
    (return self.customs))
  (defn getDownloads [self]
    (return self.downloads))
  (defn getGroups [self]
    (return self.groups))
  (defn getOptions [self]
    (return self.options))
  (defn getPermissions [self]
    (return self.permissions))
  (defn getSpecials [self]
    (return self.specials))
  (defn setDownloadable [self #^ bool downloadable]
    (setv self.downloadable downloadable)
    None)
  (defn isDownloadable [self]
    (return self.downloadable))
  (defn getEnabled [self]
    (return self.enabled))
  (defn getTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv itemTotal (Money self.price))
    ((if (= (. (type itemTotal) __name__) "Money") (getattr itemTotal "multiply_j1_2" itemTotal.multiply) itemTotal.multiply) (int (int self.number)))
    (return itemTotal))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF self.commonStrings.START self "toHashMap"))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put self.basicItemData.ID self.itemId)
    (hashMap.put self.basicItemData.NUMBER self.number)
    (hashMap.put self.basicItemData.INBASKETS self.inBaskets)
    (hashMap.put self.basicItemData.WEIGHT self.weight)
    (hashMap.put (. (EntryData.getInstance) ENABLE) self.enabled)
    (hashMap.put self.basicItemData.NEWORUSED self.newOrUsed)
    (hashMap.put self.basicItemData.SUMMARY self.summary)
    (hashMap.put self.basicItemData.DISTRIBUTOR self.distributor)
    (hashMap.put self.basicItemData.IDUSEDBYDISTRIBUTOR self.idUsedByDistributor)
    (hashMap.put self.basicItemData.PRODUCEDBY self.producedBy)
    (hashMap.put self.basicItemData.PRODUCTIONDATE self.productionDate)
    (hashMap.put self.basicItemData.STARTPRODUCTIONDATE self.startProductionDate)
    (hashMap.put self.basicItemData.DESCRIPTION self.description)
    (hashMap.put self.basicItemData.KEYWORDS self.keywords)
    (hashMap.put self.basicItemData.CATEGORY self.category)
    (hashMap.put self.basicItemData.TYPE self.type_)
    (hashMap.put self.basicItemData.SMALLIMAGE self.smallImage)
    (hashMap.put self.basicItemData.MEDIUMIMAGE self.mediumImage)
    (hashMap.put self.basicItemData.LARGEIMAGE self.largeImage)
    (setv calendar (Calendar.getInstance))
    (setv time (str (int (calendar.getTimeInMillis))))
    (hashMap.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (hashMap.put self.basicItemData.PRICE (str self.price))
    (hashMap.put self.basicItemData.COMMENT self.comment)
    (hashMap.put self.basicItemData.CUSTOMS self.customs)
    (hashMap.put self.basicItemData.DOWNLOADS (self.getDownloads))
    (hashMap.put self.basicItemData.GROUPS self.groups)
    (hashMap.put self.basicItemData.OPTIONS self.options)
    (hashMap.put self.basicItemData.PERMISSIONS self.permissions)
    (hashMap.put self.basicItemData.SPECIALS self.specials)
    (return hashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF self.commonStrings.START self "toVector"))
    (setv values (BasicArrayListD))
    (values.add self.itemId)
    (values.add self.number)
    (values.add self.inBaskets)
    (values.add self.weight)
    (values.add self.enabled)
    (values.add self.newOrUsed)
    (values.add self.summary)
    (values.add self.distributor)
    (values.add self.idUsedByDistributor)
    (values.add self.producedBy)
    (values.add self.productionDate)
    (values.add self.startProductionDate)
    (values.add self.description)
    (values.add self.keywords)
    (values.add self.category)
    (values.add self.type_)
    (values.add (self.getSmallImage))
    (values.add (self.getMediumImage))
    (values.add (self.getLargeImage))
    (setv calendar (Calendar.getInstance))
    (setv time (str (int (calendar.getTimeInMillis))))
    (values.add time)
    (values.add time)
    (values.add (str self.price))
    (values.add self.comment)
    (values.add self.customs)
    (values.add (self.getDownloads))
    (values.add self.groups)
    (values.add self.options)
    (values.add self.permissions)
    (values.add self.specials)
    (return values))
  (defn getKey [self]
    (return (self.getId))))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.data.generator.ProductIdGenerator import ProductIdGenerator
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])

