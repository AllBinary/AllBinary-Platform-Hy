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
; package org.allbinary.business.user.quoterequest
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(defclass QuoteRequest []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "projectInfo" (vars self))
      (setv self.projectInfo None))
    (when (not-in "userComments" (vars self))
      (setv self.userComments None))
    (when (not-in "budget" (vars self))
      (setv self.budget None))
    (when (not-in "timeFrame" (vars self))
      (setv self.timeFrame None))
    (when (not-in "comments" (vars self))
      (setv self.comments None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self #^ str userName #^ HttpServletRequest request]
    (import org.allbinary.business.quoterequest.QuoteRequestData [QuoteRequestData])
    (import org.allbinary.data.generator.QuoteRequestIdGenerator [QuoteRequestIdGenerator])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv quoteRequestData (QuoteRequestData.getInstance))
    (setv self.id (. (QuoteRequestIdGenerator) (getNext)))
    (self.setUserName userName)
    (self.setProjectInfo (request.getParameter quoteRequestData.PROJECT_INFO))
    (self.setUserComments (request.getParameter quoteRequestData.CUSTOMER_COMMENTS))
    (self.setBudget (request.getParameter quoteRequestData.BUDGET))
    (self.setTimeFrame (request.getParameter quoteRequestData.TIMEFRAME))
    (self.setComments (request.getParameter quoteRequestData.COMMENTS))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
      (self.logUtil.putF (+ "Created with: " (java_str (self.toHashMap))) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.quoterequest.QuoteRequestData [QuoteRequestData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv quoteRequestData (QuoteRequestData.getInstance))
    (setv self.id (hashMap.get quoteRequestData.ID))
    (self.setUserName (hashMap.get UserData.USERNAME))
    (self.setProjectInfo (hashMap.get quoteRequestData.PROJECT_INFO))
    (self.setUserComments (hashMap.get quoteRequestData.CUSTOMER_COMMENTS))
    (self.setBudget (hashMap.get quoteRequestData.BUDGET))
    (self.setTimeFrame (hashMap.get quoteRequestData.TIMEFRAME))
    (self.setComments (hashMap.get quoteRequestData.COMMENTS))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPER))
      (self.logUtil.putF (+ "Created with: " (java_str (self.toHashMap))) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn isValid [self]
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv valid True)
      (when (or (is self.userName None) (< (len self.userName) 4) (> (len self.userName) 250))
        (setv valid False))
      (when (or (is self.projectInfo None) (< (len self.projectInfo) 0) (> (len self.projectInfo) AbSqlData.MAXBLOB))
        (setv valid False))
      (when (or (is self.userComments None) (< (len self.userComments) 0) (> (len self.userComments) AbSqlData.MAXBLOB))
        (setv valid False))
      (when (or (is self.budget None) (< (len self.budget) 0) (> (len self.budget) AbSqlData.MAXBLOB))
        (setv valid False))
      (when (or (is self.timeFrame None) (< (len self.timeFrame) 0) (> (len self.timeFrame) AbSqlData.MAXBLOB))
        (setv valid False))
      (when (or (is self.comments None) (< (len self.comments) 0) (> (len self.comments) AbSqlData.MAXBLOB))
        (setv valid False))
      (return valid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (when (or (is self.userName None) (< (len self.userName) 4) (> (len self.userName) 250))
        (stringBuffer.append "Please enter a User Name with more than 4 characters.<br>"))
      (when (or (is self.projectInfo None) (< (len self.projectInfo) 0) (> (len self.projectInfo) AbSqlData.MAXBLOB))
        (stringBuffer.append (+ "Please enter Project Info with less than " (str AbSqlData.MAXBLOB) " characters.<br>")))
      (when (or (is self.userComments None) (< (len self.userComments) 0) (> (len self.userComments) AbSqlData.MAXBLOB))
        (stringBuffer.append (+ "Please enter User Comments with less than " (str AbSqlData.MAXBLOB) " characters.<br>")))
      (when (or (is self.budget None) (< (len self.budget) 0) (> (len self.budget) AbSqlData.MAXBLOB))
        (stringBuffer.append (+ "Please enter Budget with less than " (str AbSqlData.MAXBLOB) " characters.<br>")))
      (when (or (is self.timeFrame None) (< (len self.timeFrame) 0) (> (len self.timeFrame) AbSqlData.MAXBLOB))
        (stringBuffer.append (+ "Please enter time frame with less than " (str AbSqlData.MAXBLOB) " characters.<br>")))
      (when (or (is self.comments None) (< (len self.comments) 0) (> (len self.comments) AbSqlData.MAXBLOB))
        (stringBuffer.append (+ "Please enter comments with less than " (str AbSqlData.MAXBLOB) " characters.<br>")))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Validating Form")))
    None)
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv values (BasicArrayListD))
    (values.add self.id)
    (values.add self.userName)
    (values.add self.projectInfo)
    (values.add self.userComments)
    (values.add self.budget)
    (values.add self.timeFrame)
    (values.add self.comments)
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.add time)
    (values.add time)
    (return values))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.quoterequest.QuoteRequestData [QuoteRequestData])
    (import org.allbinary.business.user.UserData [UserData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv quoteRequestData (QuoteRequestData.getInstance))
    (setv values (. (StdUtil.getInstance) (createHashMap)))
    (values.put UserData.USERNAME self.userName)
    (values.put quoteRequestData.PROJECT_INFO self.projectInfo)
    (values.put quoteRequestData.CUSTOMER_COMMENTS self.userComments)
    (values.put quoteRequestData.BUDGET self.budget)
    (values.put quoteRequestData.TIMEFRAME self.timeFrame)
    (values.put quoteRequestData.COMMENTS self.comments)
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (values.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return values))
  (defn setUserName [self #^ str value]
    (setv self.userName value)
    None)
  (defn setProjectInfo [self #^ str value]
    (setv self.projectInfo value)
    None)
  (defn setUserComments [self #^ str value]
    (setv self.userComments value)
    None)
  (defn setBudget [self #^ str value]
    (setv self.budget value)
    None)
  (defn setTimeFrame [self #^ str value]
    (setv self.timeFrame value)
    None)
  (defn setComments [self #^ str value]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.comments value)
    (setv stringUtil (StringUtil.getInstance))
    (when (is self.comments None)
      (setv self.comments stringUtil.EMPTY_STRING))
    None)
  (defn getUserName [self]
    (return self.userName))
  (defn getProjectInfo [self]
    (return self.projectInfo))
  (defn getUserComments [self]
    (return self.userComments))
  (defn getBudget [self]
    (return self.budget))
  (defn getTimeFrame [self]
    (return self.timeFrame))
  (defn getComments [self]
    (return self.comments)))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.quoterequest.QuoteRequestData import QuoteRequestData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.data.generator.QuoteRequestIdGenerator import QuoteRequestIdGenerator
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlData import AbSqlData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

