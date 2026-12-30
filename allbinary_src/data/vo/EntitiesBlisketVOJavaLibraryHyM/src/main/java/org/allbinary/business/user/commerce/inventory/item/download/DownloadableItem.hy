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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import datetime)
(import java.util.Calendar [Calendar])
(defclass DownloadableItem []
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "basicItemId" (vars self))
      (setv self.basicItemId None))
    (when (not-in "enabled" (vars self))
      (setv self.enabled None))
    (when (not-in "system" (vars self))
      (setv self.system None))
    (when (not-in "platform" (vars self))
      (setv self.platform None))
    (when (not-in "specialName" (vars self))
      (setv self.specialName None))
    (when (not-in "version" (vars self))
      (setv self.version None))
    (when (not-in "changes" (vars self))
      (setv self.changes None))
    (when (not-in "licenseFile" (vars self))
      (setv self.licenseFile None))
    (when (not-in "file" (vars self))
      (setv self.file None))
    (when (not-in "size" (vars self))
      (setv self.size None))
    (when (not-in "validTime" (vars self))
      (setv self.validTime None))
    (when (not-in "retries" (vars self))
      (setv self.retries None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ str id]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.data.generator.ProductIdGenerator [ProductIdGenerator])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.id (. (ProductIdGenerator) (getNext)))
    (setv self.basicItemId id)
    (setv self.enabled (. (EntryData.getInstance) YES))
    (setv self.system "Java")
    (setv self.platform "Android")
    (setv self.specialName EMPTY_STRING)
    (setv self.version EMPTY_STRING)
    (setv self.changes EMPTY_STRING)
    (setv self.licenseFile EMPTY_STRING)
    (setv self.file EMPTY_STRING)
    (setv self.size 0)
    (setv self.validTime 0)
    (setv self.retries EMPTY_STRING)
    None)
  (defn _constructor1_2 [self #^ HashMap hashMap]
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.time.TimeUtil [TimeUtil])
    (__class__._init_fields self)
    (setv self.id (hashMap.get DownloadItemData.ID))
    (setv self.basicItemId (hashMap.get (. (BasicItemData.getInstance) ID)))
    (setv self.enabled (hashMap.get (. (EntryData.getInstance) ENABLE)))
    (setv self.system (hashMap.get DownloadItemData.SYSTEM))
    (setv self.platform (hashMap.get DownloadItemData.PLATFORM))
    (setv self.specialName (hashMap.get DownloadItemData.SPECIAL_NAME))
    (setv self.version (hashMap.get DownloadItemData.VERSION))
    (setv self.changes (hashMap.get DownloadItemData.CHANGES))
    (setv self.licenseFile (hashMap.get DownloadItemData.LICENSE_FILE))
    (setv self.file (hashMap.get DownloadItemData.FILE))
    (setv value (hashMap.get DownloadItemData.SIZE))
    (if (not (. (StringValidationUtil.getInstance) (isEmpty value)))
      (setv self.size (int value))
      (setv self.size (int 0)))
    (setv validTime (hashMap.get DownloadItemData.VALID_TIME))
    (if (not (. (StringValidationUtil.getInstance) (isEmpty validTime)))
      (setv self.validTime (int validTime))
      (do
        (setv totalYears (hashMap.get DownloadItemData.VALID_TIME_YEARS))
        (setv totalMonths (hashMap.get DownloadItemData.VALID_TIME_MONTHS))
        (setv totalDays (hashMap.get DownloadItemData.VALID_TIME_DAYS))
        (setv totalHours (hashMap.get DownloadItemData.VALID_TIME_HOURS))
        (setv totalMinutes (hashMap.get DownloadItemData.VALID_TIME_MINUTES))
        (setv totalSeconds (hashMap.get DownloadItemData.VALID_TIME_SECONDS))
        (setv totalTime (. (TimeUtil.getInstance) (getTotalTime totalYears totalMonths totalDays totalHours totalMinutes totalSeconds)))
        (setv self.validTime (int totalTime))))
    (setv self.retries (hashMap.get DownloadItemData.RETRIES))
    None)
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv calendar (Calendar.getInstance))
    (setv time (str (int (calendar.getTimeInMillis))))
    (setv values (BasicArrayListD))
    (values.add (self.getId))
    (values.add self.basicItemId)
    (values.add self.enabled)
    (values.add (self.getSpecialName))
    (values.add (self.getVersion))
    (values.add (self.getChanges))
    (values.add (self.getSystem))
    (values.add (self.getPlatform))
    (values.add (self.getLicenseFile))
    (values.add (self.getFile))
    (values.add (str (self.getSize)))
    (values.add (str (self.getValidTime)))
    (values.add (self.getRetries))
    (values.add time)
    (values.add time)
    (return values))
  (defn toHashMap [self]
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData [DownloadItemData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv values (. (StdUtil.getInstance) (createHashMap)))
    (values.put DownloadItemData.ID (self.getId))
    (values.put (. (BasicItemData.getInstance) ID) self.basicItemId)
    (values.put (. (EntryData.getInstance) ENABLE) self.enabled)
    (values.put DownloadItemData.SYSTEM (self.getSystem))
    (values.put DownloadItemData.PLATFORM (self.getPlatform))
    (values.put DownloadItemData.SPECIAL_NAME (self.getSpecialName))
    (values.put DownloadItemData.VERSION (self.getVersion))
    (values.put DownloadItemData.CHANGES (self.getChanges))
    (values.put DownloadItemData.LICENSE_FILE (self.getLicenseFile))
    (values.put DownloadItemData.FILE (self.getFile))
    (values.put DownloadItemData.SIZE (str (self.getSize)))
    (values.put DownloadItemData.VALID_TIME (str (self.getValidTime)))
    (values.put DownloadItemData.RETRIES (self.getRetries))
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return values))
  (defn getId [self]
    (return self.id))
  (defn getSystem [self]
    (return self.system))
  (defn getPlatform [self]
    (return self.platform))
  (defn getSpecialName [self]
    (return self.specialName))
  (defn getVersion [self]
    (return self.version))
  (defn getChanges [self]
    (return self.changes))
  (defn getLicenseFile [self]
    (return self.licenseFile))
  (defn getFile [self]
    (return self.file))
  (defn getSize [self]
    (return self.size))
  (defn getValidTime [self]
    (return self.validTime))
  (defn getRetries [self]
    (return self.retries)))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.data.generator.ProductIdGenerator import ProductIdGenerator
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.time.TimeUtil import TimeUtil

