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
; package org.allbinary.business.context.modules.storefronts
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.context.modules.storefronts.BasicStoreFrontInterface [BasicStoreFrontInterface])
(defclass BasicStoreFront [BasicStoreFrontInterface]
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "userName" (vars self))
      (setv self.userName None))
    (when (not-in "basketName" (vars self))
      (setv self.basketName None))
    (when (not-in "homeHostName" (vars self))
      (setv self.homeHostName None))
    (when (not-in "homeHostNamePath" (vars self))
      (setv self.homeHostNamePath None))
    (when (not-in "hostName" (vars self))
      (setv self.hostName None))
    (when (not-in "hostNamePath" (vars self))
      (setv self.hostNamePath None))
    (when (not-in "testHomeHostName" (vars self))
      (setv self.testHomeHostName None))
    (when (not-in "testHomeHostNamePath" (vars self))
      (setv self.testHomeHostNamePath None))
    (when (not-in "testHostName" (vars self))
      (setv self.testHostName None))
    (when (not-in "testHostNamePath" (vars self))
      (setv self.testHostNamePath None))
    (when (not-in "imagePath" (vars self))
      (setv self.imagePath None))
    (when (not-in "staticPath" (vars self))
      (setv self.staticPath None))
    (when (not-in "categoryPath" (vars self))
      (setv self.categoryPath None))
    (when (not-in "inventoryControl" (vars self))
      (setv self.inventoryControl None))
    (when (not-in "subStores" (vars self))
      (setv self.subStores None))
    (when (not-in "tagLocation" (vars self))
      (setv self.tagLocation None))
    (when (not-in "packageLocation" (vars self))
      (setv self.packageLocation None))
    (when (not-in "ftp" (vars self))
      (setv self.ftp None))
    (when (not-in "ftpPath" (vars self))
      (setv self.ftpPath None))
    (when (not-in "ftpUserName" (vars self))
      (setv self.ftpUserName None))
    (when (not-in "ftpPassword" (vars self))
      (setv self.ftpPassword None))
    (when (not-in "testFtp" (vars self))
      (setv self.testFtp None))
    (when (not-in "testFtpPath" (vars self))
      (setv self.testFtpPath None))
    (when (not-in "testFtpUserName" (vars self))
      (setv self.testFtpUserName None))
    (when (not-in "testFtpPassword" (vars self))
      (setv self.testFtpPassword None))
    (when (not-in "timeCreated" (vars self))
      (setv self.timeCreated None))
    (when (not-in "lastModified" (vars self))
      (setv self.lastModified None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self #^ HashMap storeHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.UserData [UserData])
    (__class__._init_fields self)
    (setv storeFrontData (StoreFrontData.getInstance))
    (setv self.name (storeHashMap.get storeFrontData.NAME))
    (setv self.userName (storeHashMap.get UserData.USERNAME))
    (setv self.basketName (storeHashMap.get storeFrontData.NAME))
    (setv self.homeHostName (storeHashMap.get storeFrontData.HOMEHOSTNAME))
    (setv self.homeHostNamePath (storeHashMap.get storeFrontData.HOMEHOSTNAMEPATH))
    (setv self.hostName (storeHashMap.get storeFrontData.HOSTNAME))
    (setv self.hostNamePath (storeHashMap.get storeFrontData.HOSTNAMEPATH))
    (setv self.testHomeHostName (storeHashMap.get storeFrontData.TESTHOMEHOSTNAME))
    (setv self.testHomeHostNamePath (storeHashMap.get storeFrontData.TESTHOMEHOSTNAMEPATH))
    (setv self.testHostName (storeHashMap.get storeFrontData.TESTHOSTNAME))
    (setv self.testHostNamePath (storeHashMap.get storeFrontData.TESTHOSTNAMEPATH))
    (setv self.imagePath (storeHashMap.get storeFrontData.IMAGEPATH))
    (setv self.staticPath (storeHashMap.get storeFrontData.STATICPATH))
    (setv self.categoryPath (storeHashMap.get storeFrontData.CATEGORYPATH))
    (setv self.inventoryControl (storeHashMap.get storeFrontData.INVENTORYCONTROL))
    (setv self.subStores (storeHashMap.get storeFrontData.SUBSTORES))
    (setv self.tagLocation (storeHashMap.get storeFrontData.TAGLOCATION))
    (setv self.packageLocation (storeHashMap.get storeFrontData.PACKAGELOCATION))
    (setv self.ftp (storeHashMap.get storeFrontData.FTP))
    (setv self.ftpPath (storeHashMap.get storeFrontData.FTPPATH))
    (setv self.ftpUserName (storeHashMap.get storeFrontData.FTPUSERNAME))
    (setv self.ftpPassword (storeHashMap.get storeFrontData.FTPPASSWORD))
    (setv self.testFtp (storeHashMap.get storeFrontData.TESTFTP))
    (setv self.testFtpPath (storeHashMap.get storeFrontData.TESTFTPPATH))
    (setv self.testFtpUserName (storeHashMap.get storeFrontData.TESTFTPUSERNAME))
    (setv self.testFtpPassword (storeHashMap.get storeFrontData.TESTFTPPASSWORD))
    (setv self.timeCreated (storeHashMap.get (. (EntryData.getInstance) TIMECREATED)))
    (setv self.lastModified (storeHashMap.get (. (EntryData.getInstance) LASTMODIFIED)))
    None)
  (defn getTestHtmlPath [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (return (+ (if (is-not (setx _js (URLGLOBALS.getTestHtmlPath)) None) _js "null") (if (is-not (setx _js (self.getCurrentHostNamePath)) None) _js "null"))))
  (defn getCurrentHostName [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (setv location None)
    (if (java_predicate URLGLOBALS "isTestingMode")
      (setv location (self.getTestHostName))
      (setv location (self.getHostName)))
    (return location))
  (defn getCurrentHostNamePath [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (setv location None)
    (if (java_predicate URLGLOBALS "isTestingMode")
      (setv location (self.getTestHostNamePath))
      (setv location (self.getHostNamePath)))
    (return location))
  (defn getCurrentHomeHostName [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (setv location None)
    (if (java_predicate URLGLOBALS "isTestingMode")
      (setv location (self.getTestHomeHostName))
      (setv location (self.getHomeHostName)))
    (return location))
  (defn getCurrentHomeHostNamePath [self]
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (setv location None)
    (if (java_predicate URLGLOBALS "isTestingMode")
      (setv location (self.getTestHomeHostNamePath))
      (setv location (self.getHomeHostNamePath)))
    (return location))
  (defn getName [self]
    (return self.name))
  (defn getUserName [self]
    (return self.userName))
  (defn getBasketName [self]
    (return self.basketName))
  (defn getHomeHostName [self]
    (return self.homeHostName))
  (defn getHomeHostNamePath [self]
    (return self.homeHostNamePath))
  (defn getHostName [self]
    (return self.hostName))
  (defn getHostNamePath [self]
    (return self.hostNamePath))
  (defn getTestHomeHostName [self]
    (return self.testHomeHostName))
  (defn getTestHomeHostNamePath [self]
    (return self.testHomeHostNamePath))
  (defn getTestHostName [self]
    (return self.testHostName))
  (defn getTestHostNamePath [self]
    (return self.testHostNamePath))
  (defn getStaticPath [self]
    (return self.staticPath))
  (defn getCategoryPath [self]
    (return self.categoryPath))
  (defn getInventoryControl [self]
    (return self.inventoryControl))
  (defn getSubStores [self]
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv tokenizer (Tokenizer (. (CommonSeps.getInstance) SEMICOLON)))
      (setv subStoreVector (tokenizer.getTokensFromString self.subStores (BasicArrayListD)))
      (return subStoreVector)
      (except [e Exception]
        (raise e)))
    None)
  (defn getTagLocation [self]
    (return self.tagLocation))
  (defn getPackageLocation [self]
    (return self.packageLocation))
  (defn getFtp [self]
    (return self.ftp))
  (defn getFtpUserName [self]
    (return self.ftpUserName))
  (defn getFtpPassword [self]
    (return self.ftpPassword))
  (defn getTestFtp [self]
    (return self.testFtp))
  (defn getTestFtpUserName [self]
    (return self.testFtpUserName))
  (defn getTestFtpPassword [self]
    (return self.testFtpPassword))
  (defn getFtpPath [self]
    (return self.ftpPath))
  (defn getTestFtpPath [self]
    (return self.testFtpPath))
  (defn getTimeCreated [self]
    (return self.timeCreated))
  (defn getLastModified [self]
    (return self.lastModified)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.UserData import UserData
; from org.allbinary.logic.string.tokens.Tokenizer import Tokenizer
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS

