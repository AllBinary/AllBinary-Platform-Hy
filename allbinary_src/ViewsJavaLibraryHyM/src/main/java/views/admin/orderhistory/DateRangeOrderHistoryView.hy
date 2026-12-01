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
; package views.admin.orderhistory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import datetime)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] DateRangeOrderHistoryView [#* (java_bases HttpStoreComponentView ValidationComponentInterface DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "VIEWALLORDERS" None))
    (. (vars self) (setdefault "VIEWORDERSINLASTHOUR" None))
    (. (vars self) (setdefault "VIEWORDERSINLASTDAY" None))
    (. (vars self) (setdefault "VIEWORDERSINLASTWEEK" None))
    (. (vars self) (setdefault "VIEWORDERSINLAST30DAYS" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "shipped" None))
    (. (vars self) (setdefault "partiallyShipped" None))
    (. (vars self) (setdefault "processing" None))
    (. (vars self) (setdefault "preprocessing" None))
    (. (vars self) (setdefault "cancelled" None))
    (. (vars self) (setdefault "dateType" None))
    (. (vars self) (setdefault "toDate" None))
    (. (vars self) (setdefault "fromDate" None))
    (. (vars self) (setdefault "fromYear" None))
    (. (vars self) (setdefault "fromMonth" None))
    (. (vars self) (setdefault "fromDay" None))
    (. (vars self) (setdefault "fromHour" None))
    (. (vars self) (setdefault "toYear" None))
    (. (vars self) (setdefault "toMonth" None))
    (. (vars self) (setdefault "toDay" None))
    (. (vars self) (setdefault "toHour" None))
    (. (vars self) (setdefault "command" None))
    (. (vars self) (setdefault "ON" None))
    (. (vars self) (setdefault "MAXLEN" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.VIEWALLORDERS "View All")
    (setv self.VIEWORDERSINLASTHOUR "Last Hour")
    (setv self.VIEWORDERSINLASTDAY "Last Day")
    (setv self.VIEWORDERSINLASTWEEK "Last Week")
    (setv self.VIEWORDERSINLAST30DAYS "30 Days")
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "shipped" (vars self))
      (setv self.shipped None))
    (when (not-in "partiallyShipped" (vars self))
      (setv self.partiallyShipped None))
    (when (not-in "processing" (vars self))
      (setv self.processing None))
    (when (not-in "preprocessing" (vars self))
      (setv self.preprocessing None))
    (when (not-in "cancelled" (vars self))
      (setv self.cancelled None))
    (when (not-in "dateType" (vars self))
      (setv self.dateType None))
    (when (not-in "toDate" (vars self))
      (setv self.toDate None))
    (when (not-in "fromDate" (vars self))
      (setv self.fromDate None))
    (when (not-in "fromYear" (vars self))
      (setv self.fromYear None))
    (when (not-in "fromMonth" (vars self))
      (setv self.fromMonth None))
    (when (not-in "fromDay" (vars self))
      (setv self.fromDay None))
    (when (not-in "fromHour" (vars self))
      (setv self.fromHour None))
    (when (not-in "toYear" (vars self))
      (setv self.toYear None))
    (when (not-in "toMonth" (vars self))
      (setv self.toMonth None))
    (when (not-in "toDay" (vars self))
      (setv self.toDay None))
    (when (not-in "toHour" (vars self))
      (setv self.toHour None))
    (when (not-in "command" (vars self))
      (setv self.command None))
    (setv self.ON "on")
    (setv self.MAXLEN 15)
    None)
  (defn __init__ [self transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.request (. (self.getPageContext) (getRequest)))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (setv self.dateType (self.request.getParameter OrderHistoryData.DATETYPE))
    (setv self.preprocessing (self.request.getParameter OrderHistoryData.PREPROCESSINGNAME))
    (setv self.shipped (self.request.getParameter OrderHistoryData.SHIPPEDNAME))
    (setv self.partiallyShipped (self.request.getParameter OrderHistoryData.PARTIALLYSHIPPEDNAME))
    (setv self.processing (self.request.getParameter OrderHistoryData.PROCESSINGNAME))
    (setv self.cancelled (self.request.getParameter OrderHistoryData.CANCELLEDNAME))
    (setv self.fromYear (self.request.getParameter OrderHistoryData.FROMYEAR))
    (setv self.fromMonth (self.request.getParameter OrderHistoryData.FROMMONTH))
    (setv self.fromDay (self.request.getParameter OrderHistoryData.FROMDAY))
    (setv self.fromHour (self.request.getParameter OrderHistoryData.FROMHOUR))
    (setv self.toYear (self.request.getParameter OrderHistoryData.TOYEAR))
    (setv self.toMonth (self.request.getParameter OrderHistoryData.TOMONTH))
    (setv self.toDay (self.request.getParameter OrderHistoryData.TODAY))
    (setv self.toHour (self.request.getParameter OrderHistoryData.TOHOUR))
    (setv self.command (self.request.getParameter GLOBALS2.ADMINCOMMAND))
    None)
  (defn addDomNodeInterfaces [self]
    (self.addDomNodeInterface self)
    None)
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.addDomNodeInterfaces)
      (return (java_super_call (super) "view"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (defn toXmlNode [self document]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory [OrderHistoryEntityFactory])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Attempt to View orders in (fromDate=")
        (stringBuffer.append self.fromDate)
        (stringBuffer.append ",toDate=")
        (stringBuffer.append self.toDate)
        (stringBuffer.append ") and status")
        (self.logUtil.putF (str stringBuffer) self "view"))
      (setv node (document.createElement OrderData.ORDERS))
      (when (and (is-not self.preprocessing None) (= (- (> self.preprocessing self.ON) (< self.preprocessing self.ON)) 0))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Adding Preprocessing Orders" self "toXmlNode"))
        (setv orderHistoryVector (. (OrderHistoryEntityFactory.getInstance) (getOrders OrderHistoryData.PREPROCESSING self.fromDate self.toDate)))
        (setv size (orderHistoryVector.size))
        (for [index (range 0 size)]
          (setv orderHistory (orderHistoryVector.get index))
          (node.appendChild (orderHistory.toXmlNode document))))
      (when (and (is-not self.shipped None) (= (- (> self.shipped self.ON) (< self.shipped self.ON)) 0))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Adding Shipped Orders" self "toXmlNode"))
        (setv orderHistoryVector (. (OrderHistoryEntityFactory.getInstance) (getOrders OrderHistoryData.SHIPPED self.fromDate self.toDate)))
        (setv size (orderHistoryVector.size))
        (for [index (range 0 size)]
          (setv orderHistory (orderHistoryVector.get index))
          (node.appendChild (orderHistory.toXmlNode document))))
      (when (and (is-not self.partiallyShipped None) (= (- (> self.partiallyShipped self.ON) (< self.partiallyShipped self.ON)) 0))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Adding Partially Shipped Orders" self "toDomNode"))
        (setv orderHistoryVector (. (OrderHistoryEntityFactory.getInstance) (getOrders OrderHistoryData.PARTIALLYSHIPPED self.fromDate self.toDate)))
        (setv size (orderHistoryVector.size))
        (for [index (range 0 size)]
          (setv orderHistory (orderHistoryVector.get index))
          (node.appendChild (orderHistory.toXmlNode document))))
      (when (and (is-not self.processing None) (= (- (> self.processing self.ON) (< self.processing self.ON)) 0))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Adding Processing Orders" self "toXmlNode"))
        (setv orderHistoryVector (. (OrderHistoryEntityFactory.getInstance) (getOrders OrderHistoryData.PROCESSING self.fromDate self.toDate)))
        (setv size (orderHistoryVector.size))
        (for [index (range 0 size)]
          (setv orderHistory (orderHistoryVector.get index))
          (node.appendChild (orderHistory.toXmlNode document))))
      (when (and (is-not self.cancelled None) (= (- (> self.cancelled self.ON) (< self.cancelled self.ON)) 0))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Adding Cancelled Orders" self "view"))
        (setv orderHistoryVector (. (OrderHistoryEntityFactory.getInstance) (getOrders OrderHistoryData.CANCELLED self.fromDate self.toDate)))
        (setv size (orderHistoryVector.size))
        (for [index (range 0 size)]
          (setv orderHistory (orderHistoryVector.get index))
          (node.appendChild (orderHistory.toXmlNode document))))
      (node.appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.PREPROCESSINGNAME OrderHistoryData.PREPROCESSING))
      (node.appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.PROCESSINGNAME OrderHistoryData.PROCESSING))
      (node.appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.CANCELLEDNAME OrderHistoryData.CANCELLED))
      (node.appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.PARTIALLYSHIPPEDNAME OrderHistoryData.PARTIALLYSHIPPED))
      (node.appendChild (ModDomHelper.createNameValueNodes document OrderHistoryData.SHIPPEDNAME OrderHistoryData.SHIPPED))
      (node.appendChild (ModDomHelper.createNameValueNodes document GLOBALS2.VIEWNAME GLOBALS2.VIEW))
      (return node)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "toXmlNode" e))
        (return None)))
    None)
  (defn isValid [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.time.TimeUtil [TimeUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv isValid True)
      (when (or (is self.dateType None) (and (!= (- (> self.dateType OrderHistoryData.TYPELONG) (< self.dateType OrderHistoryData.TYPELONG)) 0) (!= (- (> self.dateType OrderHistoryData.TYPECAESAR) (< self.dateType OrderHistoryData.TYPECAESAR)) 0)))
        (setv isValid False))
      (when (is-not self.dateType None)
        (cond
          (= (- (> self.dateType OrderHistoryData.TYPELONG) (< self.dateType OrderHistoryData.TYPELONG)) 0)
            (do
              (setv calendar (datetime.datetime.now))
              (setv currentTime (calendar.getTimeInMillis))
              (setv rangeDate (. (StringUtil.getInstance) EMPTY_STRING))
              (cond
                (= (- (> self.command self.VIEWORDERSINLASTHOUR) (< self.command self.VIEWORDERSINLASTHOUR)) 0)
                  (do
                    (setv oneHour (* 60 60 1000))
                    (setv rangeDate (str (int oneHour))))
                (= (- (> self.command self.VIEWORDERSINLASTDAY) (< self.command self.VIEWORDERSINLASTDAY)) 0)
                  (do
                    (setv oneDay (* 24 60 60 1000))
                    (setv rangeDate (str (int oneDay))))
                (= (- (> self.command self.VIEWORDERSINLASTWEEK) (< self.command self.VIEWORDERSINLASTWEEK)) 0)
                  (do
                    (setv oneWeek (* 7 24 60 60 1000))
                    (setv rangeDate (str (int oneWeek))))
                (= (- (> self.command self.VIEWORDERSINLAST30DAYS) (< self.command self.VIEWORDERSINLAST30DAYS)) 0)
                  (do
                    (setv thirtyDays (* 30 24 60 60 1000))
                    (setv rangeDate (str (int thirtyDays))))
                (= (- (> self.command self.VIEWALLORDERS) (< self.command self.VIEWALLORDERS)) 0)
                  (setv rangeDate (str (int currentTime))))
              (setv rangeDateLong (int (int rangeDate)))
              (setv self.fromDate (str (int (- currentTime rangeDateLong))))
              (setv time (str (str (int currentTime))))
              (setv self.toDate time))
          (= (- (> self.dateType OrderHistoryData.TYPECAESAR) (< self.dateType OrderHistoryData.TYPECAESAR)) 0)
            (do
              (setv calendar (datetime.datetime.now))
              (. (TimeUtil.getInstance) (setCalendar calendar self.fromYear self.fromMonth self.fromDay self.fromHour))
              (setv self.fromDate (str (int (calendar.getTimeInMillis))))
              (. (TimeUtil.getInstance) (setCalendar calendar self.toYear self.toMonth self.toDay self.toHour))
              (setv self.toDate (str (int (calendar.getTimeInMillis))))))
        (when (or (. (StringValidationUtil.getInstance) (isEmpty self.toDate)) (> (len self.toDate) self.MAXLEN))
          (setv isValid False))
        (when (or (. (StringValidationUtil.getInstance) (isEmpty self.fromDate)) (> (len self.fromDate) self.MAXLEN))
          (setv isValid False)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Attempt to View orders in (fromDate=")
        (stringBuffer.append self.fromDate)
        (stringBuffer.append ",toDate=")
        (stringBuffer.append self.toDate)
        (stringBuffer.append ")")
        (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
      (return isValid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.put "Exception in validation" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv result (StringMaker))
      (when (or (is self.dateType None) (and (!= (- (> self.dateType OrderHistoryData.TYPELONG) (< self.dateType OrderHistoryData.TYPELONG)) 0) (!= (- (> self.dateType OrderHistoryData.TYPECAESAR) (< self.dateType OrderHistoryData.TYPECAESAR)) 0)))
        (result.append "DATETYPE not recognized"))
      (when (or (. (StringValidationUtil.getInstance) (isEmpty self.toDate)) (> (len self.toDate) self.MAXLEN))
        (result.append "Invalid To Date"))
      (when (or (. (StringValidationUtil.getInstance) (isEmpty self.fromDate)) (> (len self.fromDate) self.MAXLEN))
        (result.append "Invalid From Date"))
      (return (str result))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Getting Validation Info")))
    None)
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from java.util.Calendar import Calendar
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.commerce.inventory.order.OrderData import OrderData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory import OrderHistoryEntityFactory
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.time.TimeUtil import TimeUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

