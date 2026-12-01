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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] DownloadableItemValidation [Validation]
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
  (defn __init__ [self downloadableItem]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.downloadableItem downloadableItem)
    None)
  (defn isValid [self]
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (or (is (self.downloadableItem.getId) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getId))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getId))) AbSqlData.MAXNUM))
        (return False))
      (when (and (is-not (self.downloadableItem.getId) None) (not (. (StringValidationUtil.getInstance) (isNumber (self.downloadableItem.getId)))))
        (return False))
      (when (or (is (self.downloadableItem.getSystem) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSystem))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSystem))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.downloadableItem.getPlatform) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getPlatform))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getPlatform))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.downloadableItem.getSpecialName) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSpecialName))) 0) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSpecialName))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.downloadableItem.getVersion) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getVersion))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getVersion))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.downloadableItem.getChanges) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getChanges))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getChanges))) AbSqlData.MAXBLOB))
        (return False))
      (if (is (self.downloadableItem.getSize) None)
        (return False)
        (do
          (setv size (str (self.downloadableItem.getSize)))
          (when (or (< (len size) 1) (> (len size) AbSqlData.MAXNUM))
            (return False))))
      (if (is (self.downloadableItem.getValidTime) None)
        (return False)
        (do
          (setv size (str (self.downloadableItem.getValidTime)))
          (when (or (< (len size) 1) (> (len size) AbSqlData.MAXNUM))
            (return False))))
      (if (is (self.downloadableItem.getRetries) None)
        (return False)
        (do
          (setv size (str (self.downloadableItem.getRetries)))
          (when (or (< (len size) 1) (> (len size) AbSqlData.MAXNUM))
            (return False))))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (when (or (is (self.downloadableItem.getId) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getId))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getId))) AbSqlData.MAXNUM))
        (stringBuffer.append "Id is invalid. Must be number < ")
        (stringBuffer.appendint (int AbSqlData.MAXNUM))
        (stringBuffer.append " and > 0 digits.<br/>"))
      (when (and (is-not (self.downloadableItem.getId) None) (not (. (StringValidationUtil.getInstance) (isNumber (self.downloadableItem.getId)))))
        (stringBuffer.append "Id is invalid. Must be > 0.<br/>"))
      (when (or (is (self.downloadableItem.getSystem) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSystem))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSystem))) AbSqlData.MAXSTRING))
        (stringBuffer.append "System value is invalid. Must be < ")
        (stringBuffer.appendint (int AbSqlData.MAXSTRING))
        (stringBuffer.append " and > 0 characters long.<br/>"))
      (when (or (is (self.downloadableItem.getPlatform) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getPlatform))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getPlatform))) AbSqlData.MAXSTRING))
        (stringBuffer.append "Platform value is invalid. Must be < ")
        (stringBuffer.appendint (int AbSqlData.MAXSTRING))
        (stringBuffer.append " and > 0 characters long.<br/>"))
      (when (or (is (self.downloadableItem.getSpecialName) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSpecialName))) 0) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getSpecialName))) AbSqlData.MAXSTRING))
        (stringBuffer.append "Special Name value is invalid. Must be < ")
        (stringBuffer.appendint (int AbSqlData.MAXSTRING))
        (stringBuffer.append " and > 0 characters long.<br/>"))
      (when (or (is (self.downloadableItem.getVersion) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getVersion))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getVersion))) AbSqlData.MAXSTRING))
        (stringBuffer.append "Version value is invalid. Must be < ")
        (stringBuffer.appendint (int AbSqlData.MAXSTRING))
        (stringBuffer.append " and > 0 characters long.<br/>"))
      (when (or (is (self.downloadableItem.getChanges) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getChanges))) 0) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.downloadableItem.getChanges))) AbSqlData.MAXBLOB))
        (stringBuffer.append "Changes value is invalid. Must be < ")
        (stringBuffer.appendint (int AbSqlData.MAXBLOB))
        (stringBuffer.append " and >= 0 characters long.<br/>"))
      (if (is (self.downloadableItem.getSize) None)
        (stringBuffer.append "File Size is null")
        (do
          (setv size (str (self.downloadableItem.getSize)))
          (when (or (< (len size) 1) (> (len size) AbSqlData.MAXNUM))
            (stringBuffer.append "File Size is invalid. Must be number < ")
            (stringBuffer.appendint (int AbSqlData.MAXNUM))
            (stringBuffer.append " and > 0 digits.<br/>"))))
      (if (is (self.downloadableItem.getValidTime) None)
        (stringBuffer.append "Valid Time is null")
        (do
          (setv size (str (self.downloadableItem.getValidTime)))
          (when (or (< (len size) 1) (> (len size) AbSqlData.MAXNUM))
            (stringBuffer.append "Valid Time is invalid. Must be number < ")
            (stringBuffer.appendint (int AbSqlData.MAXNUM))
            (stringBuffer.append " and > 0 digits.<br/>"))))
      (if (is (self.downloadableItem.getRetries) None)
        (stringBuffer.append "Retries is null")
        (do
          (setv size (str (self.downloadableItem.getRetries)))
          (when (or (< (len size) 1) (> (len size) AbSqlData.MAXNUM))
            (stringBuffer.append "Retries is invalid. Must be number < ")
            (stringBuffer.appendint (int AbSqlData.MAXNUM))
            (stringBuffer.append " and > 0 digits.<br/>"))))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Validating Form")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlData import AbSqlData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

