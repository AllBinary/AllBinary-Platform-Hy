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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] BasicItemValidation [Validation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "MAXWEIGHT" 0))
    (. (vars self) (setdefault "MAXPRICE" 0))
    (. (vars self) (setdefault "itemInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.MAXWEIGHT 14)
    (setv self.MAXPRICE 14)
    (when (not-in "itemInterface" (vars self))
      (setv self.itemInterface None))
    None)
  (defn __init__ [self itemInterface]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.itemInterface itemInterface)
    None)
  (defn isValid [self]
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (or (is (self.itemInterface.getId) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getId))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getId))) AbSqlData.MAXNUM))
        (return False))
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (when (and (is-not (self.itemInterface.getId) None) (not (stringValidationUtil.isNumber (self.itemInterface.getId))))
        (return False))
      (when (or (is (self.itemInterface.getNumber) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNumber))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNumber))) AbSqlData.MAXNUM))
        (return False))
      (when (and (is-not (self.itemInterface.getNumber) None) (not (stringValidationUtil.isNumber (self.itemInterface.getNumber))))
        (return False))
      (when (or (is (self.itemInterface.getInBaskets) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getInBaskets))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getInBaskets))) AbSqlData.MAXNUM))
        (return False))
      (when (and (is-not (self.itemInterface.getInBaskets) None) (not (stringValidationUtil.isNumber (self.itemInterface.getInBaskets))))
        (return False))
      (when (or (is (self.itemInterface.getWeight) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getWeight))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getWeight))) self.MAXWEIGHT))
        (return False))
      (when (and (is-not (self.itemInterface.getWeight) None) (not (stringValidationUtil.isNumber (self.itemInterface.getWeight))))
        (return False))
      (when (or (is (self.itemInterface.getEnabled) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getEnabled))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getEnabled))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.itemInterface.getNewOrUsed) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNewOrUsed))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNewOrUsed))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.itemInterface.getSummary) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSummary))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSummary))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.itemInterface.getDescription) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDescription))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDescription))) AbSqlData.MAXBLOB))
        (return False))
      (when (or (is (self.itemInterface.getKeywords) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getKeywords))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getKeywords))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.itemInterface.getCategory) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCategory))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCategory))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.itemInterface.getType) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getType))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getType))) AbSqlData.MAXSTRING))
        (return False))
      (when (or (is (self.itemInterface.getPrice) None) (not (java_predicate (self.itemInterface.getPrice) "isValid")))
        (return False))
      (when (or (is (self.itemInterface.getCustoms) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCustoms))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCustoms))) AbSqlData.MAXNUM))
        (return False))
      (when (or (is (self.itemInterface.getDownloads) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDownloads))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDownloads))) AbSqlData.MAXNUM))
        (return False))
      (when (or (is (self.itemInterface.getGroups) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getGroups))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getGroups))) AbSqlData.MAXNUM))
        (return False))
      (when (or (is (self.itemInterface.getOptions) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getOptions))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getOptions))) AbSqlData.MAXNUM))
        (return False))
      (when (or (is (self.itemInterface.getPermissions) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getPermissions))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getPermissions))) AbSqlData.MAXNUM))
        (return False))
      (when (or (is (self.itemInterface.getSpecials) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSpecials))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSpecials))) AbSqlData.MAXNUM))
        (return False))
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
      (when (or (is (self.itemInterface.getId) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getId))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getId))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Id is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (when (and (is-not (self.itemInterface.getId) None) (not (stringValidationUtil.isNumber (self.itemInterface.getId))))
        (stringBuffer.append "Id is invalid. Must be > 0.<br />"))
      (when (or (is (self.itemInterface.getNumber) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNumber))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNumber))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Number of items is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (when (and (is-not (self.itemInterface.getNumber) None) (not (stringValidationUtil.isNumber (self.itemInterface.getNumber))))
        (stringBuffer.append "Number of items value is not a valid number.<br />"))
      (when (or (is (self.itemInterface.getInBaskets) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getInBaskets))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getInBaskets))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Number in baskets is invalid. Must be < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (when (and (is-not (self.itemInterface.getInBaskets) None) (not (stringValidationUtil.isNumber (self.itemInterface.getInBaskets))))
        (stringBuffer.append "In Baskets value is not a valid number.<br />"))
      (when (or (is (self.itemInterface.getWeight) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getWeight))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getWeight))) self.MAXWEIGHT))
        (stringBuffer.append (+ "Weight value is invalid. Must be < " (str self.MAXWEIGHT) " and > 0 digits.<br />")))
      (when (and (is-not (self.itemInterface.getWeight) None) (not (stringValidationUtil.isNumber (self.itemInterface.getWeight))))
        (stringBuffer.append "Weight value is not a valid number.<br />"))
      (when (or (is (self.itemInterface.getEnabled) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getEnabled))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getEnabled))) AbSqlData.MAXSTRING))
        (stringBuffer.append (+ "For Sale value is invalid. Must be < " (str AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))
      (when (or (is (self.itemInterface.getNewOrUsed) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNewOrUsed))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getNewOrUsed))) AbSqlData.MAXSTRING))
        (stringBuffer.append (+ "New Or Used value is invalid. Must be < " (str AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))
      (when (or (is (self.itemInterface.getSummary) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSummary))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSummary))) AbSqlData.MAXSTRING))
        (stringBuffer.append (+ "Summary value is invalid. Must be < " (str AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))
      (when (or (is (self.itemInterface.getDescription) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDescription))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDescription))) AbSqlData.MAXBLOB))
        (stringBuffer.append (+ "Description value is invalid. Must be < " (str AbSqlData.MAXBLOB) " and > 0 characters long.<br />")))
      (when (or (is (self.itemInterface.getKeywords) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getKeywords))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getKeywords))) AbSqlData.MAXSTRING))
        (stringBuffer.append (+ "Keywords value is invalid. Must be < " (str AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))
      (when (or (is (self.itemInterface.getCategory) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCategory))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCategory))) AbSqlData.MAXSTRING))
        (stringBuffer.append (+ "Category value is invalid. Must be < " (str AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))
      (when (or (is (self.itemInterface.getType) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getType))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getType))) AbSqlData.MAXSTRING))
        (stringBuffer.append (+ "Type value is invalid. Must be < " (str AbSqlData.MAXSTRING) " and > 0 characters long.<br />")))
      (when (or (is (self.itemInterface.getPrice) None) (not (java_predicate (self.itemInterface.getPrice) "isValid")))
        (stringBuffer.append (+ "Price value is invalid. Must be < " (str self.MAXPRICE) " and > 0 in length.<br />")))
      (when (or (is (self.itemInterface.getCustoms) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCustoms))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getCustoms))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Custom items value is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (when (or (is (self.itemInterface.getDownloads) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDownloads))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getDownloads))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Downloadable item value is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (when (or (is (self.itemInterface.getGroups) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getGroups))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getGroups))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Group item value is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (when (or (is (self.itemInterface.getOptions) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getOptions))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getOptions))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Option item value is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (when (or (is (self.itemInterface.getPermissions) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getPermissions))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getPermissions))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Permission item value is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
      (when (or (is (self.itemInterface.getSpecials) None) (< (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSpecials))) 1) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.itemInterface.getSpecials))) AbSqlData.MAXNUM))
        (stringBuffer.append (+ "Special item value is invalid. Must be number < " (str AbSqlData.MAXNUM) " and > 0 digits.<br />")))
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

