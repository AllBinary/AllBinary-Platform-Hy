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
; package org.allbinary.logic.communication.smtp.event
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass UserEmailEventNameData []
  (setv #^ object CLASS_LOCK_OBJECT None)
  (setv #^ HashMap userNameEvenNameHashMap None)
  (setv #^ int nextId 0)
  (setv #^ UserEmailEventNameData INSTALLER None)
  (setv #^ UserEmailEventNameData EXCEPTION None)
  (setv #^ UserEmailEventNameData LOGGEDEXCEPTION None)
  (setv #^ UserEmailEventNameData ERROR None)
  (setv #^ UserEmailEventNameData OUTOFMEMORY None)
  (setv #^ UserEmailEventNameData ADMINGENERATINGSTATICPAGES None)
  (setv #^ UserEmailEventNameData STOREERROROCCURRED None)
  (setv #^ UserEmailEventNameData STOREOUTOFMEMORY None)
  (setv #^ UserEmailEventNameData STORECREATED None)
  (setv #^ UserEmailEventNameData STOREOPENED None)
  (setv #^ UserEmailEventNameData STORECLOSED None)
  (setv #^ UserEmailEventNameData STOREGENERATINGSTATICPAGES None)
  (setv #^ UserEmailEventNameData PRODUCTISOUT None)
  (setv #^ UserEmailEventNameData PRODUCTISAVAILABLE None)
  (setv #^ UserEmailEventNameData PRODUCTISOLD None)
  (setv #^ UserEmailEventNameData PRODUCTISONSALE None)
  (setv #^ UserEmailEventNameData PRODUCTSALEISOVER None)
  (setv #^ UserEmailEventNameData ORDERPREPROCESSING None)
  (setv #^ UserEmailEventNameData ORDERPROCESSING None)
  (setv #^ UserEmailEventNameData ORDERCANCELLED None)
  (setv #^ UserEmailEventNameData ORDERPARTIALLYSHIPPED None)
  (setv #^ UserEmailEventNameData ORDERSHIPPED None)
  (setv #^ UserEmailEventNameData QUOTEREQUEST None)
  (setv #^ UserEmailEventNameData NEWPASSWORD None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (setv self.lockObject (object))
    (when (not-in "eventNameId" (vars self))
      (setv self.eventNameId 0))
    (when (not-in "eventHandlerName" (vars self))
      (setv self.eventHandlerName None))
    None)
  (defn __init__ [self #^ str eventHandlerName]
    (__class__._init_fields self)
    (setv self.eventHandlerName eventHandlerName)
    (self.initNextId)
    (UserEmailEventNameData.userNameEvenNameHashMap.put self.eventHandlerName self)
    None)
  (defn initNextId [self]
    (with [(java_monitor self.lockObject)]
      (setv self.eventNameId UserEmailEventNameData.nextId)
      (setv UserEmailEventNameData.nextId (if (!= UserEmailEventNameData.nextId 2147483647) (+ UserEmailEventNameData.nextId 1) (- 2147483648))))
    None)
  (defn isEvent [self #^ str userEmailEventNameString]
    (return (UserEmailEventNameData.userNameEvenNameHashMap.containsKey userEmailEventNameString)))
  (defn [staticmethod] getInstance [#^ str userEmailEventNameString]
    (with [(java_monitor UserEmailEventNameData.CLASS_LOCK_OBJECT)]
      (setv userEmailEventNameData (UserEmailEventNameData.userNameEvenNameHashMap.get userEmailEventNameString))
      (if (is userEmailEventNameData None)
        (raise (Exception))
        (return userEmailEventNameData)))
    None)
  (defn toString [self]
    (return self.eventHandlerName))
  (defn __str__ [self]
    (return (self.toString))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.logic.StdUtil import StdUtil
(defn _UserEmailEventNameData_CLASS_LOCK_OBJECT []
  (return (object)))

(lazy_static UserEmailEventNameData "CLASS_LOCK_OBJECT" _UserEmailEventNameData_CLASS_LOCK_OBJECT)
(defn _UserEmailEventNameData_userNameEvenNameHashMap []
  (import java.util.HashMap [HashMap])
  (import org.allbinary.logic.StdUtil [StdUtil])
  (return (. (StdUtil.getInstance) (createHashMap))))

(lazy_static UserEmailEventNameData "userNameEvenNameHashMap" _UserEmailEventNameData_userNameEvenNameHashMap)
(defn _UserEmailEventNameData_INSTALLER []
  (return (UserEmailEventNameData "Installer")))

(lazy_static UserEmailEventNameData "INSTALLER" _UserEmailEventNameData_INSTALLER)
(defn _UserEmailEventNameData_EXCEPTION []
  (return (UserEmailEventNameData "Exception")))

(lazy_static UserEmailEventNameData "EXCEPTION" _UserEmailEventNameData_EXCEPTION)
(defn _UserEmailEventNameData_LOGGEDEXCEPTION []
  (return (UserEmailEventNameData "Logged Exception")))

(lazy_static UserEmailEventNameData "LOGGEDEXCEPTION" _UserEmailEventNameData_LOGGEDEXCEPTION)
(defn _UserEmailEventNameData_ERROR []
  (return (UserEmailEventNameData "Error")))

(lazy_static UserEmailEventNameData "ERROR" _UserEmailEventNameData_ERROR)
(defn _UserEmailEventNameData_OUTOFMEMORY []
  (return (UserEmailEventNameData "Out Of Memory Error")))

(lazy_static UserEmailEventNameData "OUTOFMEMORY" _UserEmailEventNameData_OUTOFMEMORY)
(defn _UserEmailEventNameData_ADMINGENERATINGSTATICPAGES []
  (return (UserEmailEventNameData "Admin Generating Static Pages")))

(lazy_static UserEmailEventNameData "ADMINGENERATINGSTATICPAGES" _UserEmailEventNameData_ADMINGENERATINGSTATICPAGES)
(defn _UserEmailEventNameData_STOREERROROCCURRED []
  (return (UserEmailEventNameData "Store Error Occurred")))

(lazy_static UserEmailEventNameData "STOREERROROCCURRED" _UserEmailEventNameData_STOREERROROCCURRED)
(defn _UserEmailEventNameData_STOREOUTOFMEMORY []
  (return (UserEmailEventNameData "Store Out Of Memory Error")))

(lazy_static UserEmailEventNameData "STOREOUTOFMEMORY" _UserEmailEventNameData_STOREOUTOFMEMORY)
(defn _UserEmailEventNameData_STORECREATED []
  (return (UserEmailEventNameData "Store Created")))

(lazy_static UserEmailEventNameData "STORECREATED" _UserEmailEventNameData_STORECREATED)
(defn _UserEmailEventNameData_STOREOPENED []
  (return (UserEmailEventNameData "Store Opened")))

(lazy_static UserEmailEventNameData "STOREOPENED" _UserEmailEventNameData_STOREOPENED)
(defn _UserEmailEventNameData_STORECLOSED []
  (return (UserEmailEventNameData "Store Closed")))

(lazy_static UserEmailEventNameData "STORECLOSED" _UserEmailEventNameData_STORECLOSED)
(defn _UserEmailEventNameData_STOREGENERATINGSTATICPAGES []
  (return (UserEmailEventNameData "Store Generating Static Pages")))

(lazy_static UserEmailEventNameData "STOREGENERATINGSTATICPAGES" _UserEmailEventNameData_STOREGENERATINGSTATICPAGES)
(defn _UserEmailEventNameData_PRODUCTISOUT []
  (return (UserEmailEventNameData "Product Is Out")))

(lazy_static UserEmailEventNameData "PRODUCTISOUT" _UserEmailEventNameData_PRODUCTISOUT)
(defn _UserEmailEventNameData_PRODUCTISAVAILABLE []
  (return (UserEmailEventNameData "Product Is Available")))

(lazy_static UserEmailEventNameData "PRODUCTISAVAILABLE" _UserEmailEventNameData_PRODUCTISAVAILABLE)
(defn _UserEmailEventNameData_PRODUCTISOLD []
  (return (UserEmailEventNameData "Product Is Old")))

(lazy_static UserEmailEventNameData "PRODUCTISOLD" _UserEmailEventNameData_PRODUCTISOLD)
(defn _UserEmailEventNameData_PRODUCTISONSALE []
  (return (UserEmailEventNameData "Product Is On Sale")))

(lazy_static UserEmailEventNameData "PRODUCTISONSALE" _UserEmailEventNameData_PRODUCTISONSALE)
(defn _UserEmailEventNameData_PRODUCTSALEISOVER []
  (return (UserEmailEventNameData "Product Sale Is Over")))

(lazy_static UserEmailEventNameData "PRODUCTSALEISOVER" _UserEmailEventNameData_PRODUCTSALEISOVER)
(defn _UserEmailEventNameData_ORDERPREPROCESSING []
  (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
  (return (UserEmailEventNameData OrderHistoryData.PREPROCESSING)))

(lazy_static UserEmailEventNameData "ORDERPREPROCESSING" _UserEmailEventNameData_ORDERPREPROCESSING)
(defn _UserEmailEventNameData_ORDERPROCESSING []
  (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
  (return (UserEmailEventNameData OrderHistoryData.PROCESSING)))

(lazy_static UserEmailEventNameData "ORDERPROCESSING" _UserEmailEventNameData_ORDERPROCESSING)
(defn _UserEmailEventNameData_ORDERCANCELLED []
  (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
  (return (UserEmailEventNameData OrderHistoryData.CANCELLED)))

(lazy_static UserEmailEventNameData "ORDERCANCELLED" _UserEmailEventNameData_ORDERCANCELLED)
(defn _UserEmailEventNameData_ORDERPARTIALLYSHIPPED []
  (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
  (return (UserEmailEventNameData OrderHistoryData.PARTIALLYSHIPPED)))

(lazy_static UserEmailEventNameData "ORDERPARTIALLYSHIPPED" _UserEmailEventNameData_ORDERPARTIALLYSHIPPED)
(defn _UserEmailEventNameData_ORDERSHIPPED []
  (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
  (return (UserEmailEventNameData OrderHistoryData.SHIPPED)))

(lazy_static UserEmailEventNameData "ORDERSHIPPED" _UserEmailEventNameData_ORDERSHIPPED)
(defn _UserEmailEventNameData_QUOTEREQUEST []
  (return (UserEmailEventNameData "Quote Request")))

(lazy_static UserEmailEventNameData "QUOTEREQUEST" _UserEmailEventNameData_QUOTEREQUEST)
(defn _UserEmailEventNameData_NEWPASSWORD []
  (return (UserEmailEventNameData "New Password")))

(lazy_static UserEmailEventNameData "NEWPASSWORD" _UserEmailEventNameData_NEWPASSWORD)

