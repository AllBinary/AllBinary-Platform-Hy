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
; package views.admin.inventory.listings
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import views.admin.inventory.listings.ProductListingInterface [ProductListingInterface])
(defclass ProductListing [ProductListingInterface]
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.directory (Directory.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "storeFronts" (vars self))
      (setv self.storeFronts None))
    (when (not-in "staticPages" (vars self))
      (setv self.staticPages None))
    (when (not-in "inventory" (vars self))
      (setv self.inventory None))
    (when (not-in "searchRequest" (vars self))
      (setv self.searchRequest None))
    (setv self.INVENTORY ".InventoryView")
    None)
  (defn __init__ [self #^ SearchRequest searchRequest]
    (import org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity [StoreFrontsEntity])
    (import org.allbinary.data.tables.staticpages.StaticPagesEntity [StaticPagesEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (__class__._init_fields self)
    (setv self.searchRequest searchRequest)
    (setv self.storeFronts (StoreFrontsEntity))
    (setv self.staticPages (StaticPagesEntity))
    (setv self.inventory (InventoryEntity))
    None)
  (defn getHashSet [self #^ StoreFrontInterface storeFront]
    (import java.util.HashSet [HashSet])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.tokens.UniqueTokens [UniqueTokens])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import views.generic.inventory.InventoryColumnUtil [InventoryColumnUtil])
    (setv inventoryColumnUtil (InventoryColumnUtil.getInstance))
    (setv keywords (inventoryColumnUtil.getColumnWhereLike self.inventory (storeFront.getCategoryPath) self.basicItemData.KEYWORDS))
    (setv subStoreVector (storeFront.getSubStores))
    (setv size (subStoreVector.size))
    (for [index (range 0 size)]
      (setv subStore (subStoreVector.get index))
      (setv substoreKeywords (inventoryColumnUtil.getColumnWhereLike self.inventory (+ (if (is-not (setx _js (. (AbPathData.getInstance) SEPARATOR)) None) _js "null") (if (is-not subStore None) subStore "null")) self.basicItemData.CATEGORY))
      (keywords.addAllList substoreKeywords))
    (setv uniqueTokens (UniqueTokens))
    (setv keywordHashSet (uniqueTokens.getWhithoutDashesAndSkipNumberOnlyTokens keywords))
    (return keywordHashSet))
  (defn savePage [self #^ str file #^ str data]
    (import org.allbinary.logic.io.AbDataOutputStream [AbDataOutputStream])
    (import org.allbinary.logic.io.DataOutputStreamFactory [DataOutputStreamFactory])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) STATICPAGEGENERATIONLOGGING))
      (self.logUtil.putF (+ "Creating File: " (if (is-not file None) file "null")) self "generateAll()"))
    (setv newFile (AbFile.createAbFile file))
    (when (newFile.exists)
      (newFile.delete))
    (newFile.createNewFile)
    (if (newFile.exists)
      (do
        (setv idOutData (. (DataOutputStreamFactory.getInstance) (getInstanceForAbFile newFile)))
        (idOutData.writeBytes data)
        (idOutData.flush)
        (. (StreamUtil.getInstance) (close idOutData))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) STATICPAGEGENERATIONLOGGING))
          (self.logUtil.putF (+ "Wrote Total Bytes: " (str (newFile.length))) self "generateAll()")))
      (raise (Exception (+ "Could Not Create: " (if (is-not file None) file "null")))))
    None)
  (defn create [self #^ str keywordData #^ HashMap keywordFilenameHashMap #^ BasicArrayList vector #^ AbPath staticPath]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.control.search.SearchParams [SearchParams])
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.SpecialCharacterUtil [SpecialCharacterUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import views.generic.inventory.InventorySearchUtil [InventorySearchUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (setv hashMap (SpecialCharacterUtil.getHashMap))
    (hashMap.put (. (CommonSeps.getInstance) SPACE) (. (StringUtil.getInstance) EMPTY_STRING))
    (setv pageName (. (Replace hashMap) (all keywordData)))
    (setv searchParams (self.searchRequest.getParams))
    (searchParams.add self.basicItemData.KEYWORDS keywordData)
    (searchParams.setStartPage (. (CommonPhoneStrings.getInstance) ZERO))
    (self.searchRequest.setParams searchParams)
    (self.searchRequest.setFileBaseName pageName)
    (setv abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (setv inventorySearchUtil (InventorySearchUtil.getInstance))
    (setv productListingPages (inventorySearchUtil.search abeClientInformation self.searchRequest vector))
    (for [index (range 0 (len productListingPages))]
      (when (is (get productListingPages index) None)
        (break))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) STATICPAGEGENERATIONLOGGING))
        (self.logUtil.putF (+ "Saving Listing: " (str index)) self "generateAll()"))
      (setv indexStr (. (StringUtil.getInstance) EMPTY_STRING))
      (when (> index 0)
        (setv indexStr (str (int index))))
      (keywordFilenameHashMap.put keywordData (+ (if (is-not pageName None) pageName "null") (if (is-not indexStr None) indexStr "null")))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append (str staticPath))
      (stringBuffer.append pageName)
      (stringBuffer.append indexStr)
      (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
      (stringBuffer.append (. (InputOutputTypeData.getInstance) DEFAULT))
      (setv file (str stringBuffer))
      (when (not ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "create_j1_1" self.directory.create) self.directory.create) staticPath))
        (raise (Exception (+ "Could Not Create Directory: " (java_str staticPath)))))
      (self.savePage file (get productListingPages index)))
    None)
  (defn addStaticPageInfoToDatabase [self #^ StoreFrontInterface storeFront #^ HashMap keywordFilenameHashMap]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv keywordHashSet (keywordFilenameHashMap.keySet))
    (setv keywordArray (keywordHashSet.toArray))
    (setv size (len keywordArray))
    (for [index (range 0 size)]
      (setv insertVector (BasicArrayListD))
      (setv keywordData (get keywordArray index))
      (setv fileName (keywordFilenameHashMap.get keywordData))
      (insertVector.add (storeFront.getName))
      (insertVector.add keywordData)
      (insertVector.add fileName)
      (self.staticPages.insert insertVector))
    None)
  (defn generateAll_j0 [self]
    (import java.util.HashMap [HashMap])
    (import java.util.HashSet [HashSet])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import views.generic.inventory.InventorySearchUtil [InventorySearchUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv storeFront (self.searchRequest.getStoreFront))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (URLGLOBALS.getWebappPath))
      (stringBuffer.append (storeFront.getName))
      (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
      (stringBuffer.append (storeFront.getStaticPath))
      (setv staticPath (AbPath (str stringBuffer) (. (StringUtil.getInstance) EMPTY_STRING)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) STATICPAGEGENERATIONLOGGING))
        (self.logUtil.putF (+ "Store Static Pages Path: " (java_str staticPath)) self "generateAll()"))
      (setv keywordHashSet (self.getHashSet storeFront))
      (setv keywordArray (keywordHashSet.toArray))
      (setv size (len keywordArray))
      (setv keywordFilenameHashMap (. (StdUtil.getInstance) (createHashMap)))
      (when (= size 0)
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Products For ")
        (stringBuffer.append (storeFront.getName))
        (stringBuffer.append " Store Not Found")
        (return (str stringBuffer)))
      (setv inventorySearchUtil (InventorySearchUtil.getInstance))
      (setv vector (inventorySearchUtil.getBasicItemIdColumn self.searchRequest))
      (for [index (range 0 size)]
        (setv keywordData (get keywordArray index))
        (when (> (len keywordData) 1)
          (self.create keywordData keywordFilenameHashMap vector staticPath)))
      (self.addStaticPageInfoToDatabase storeFront keywordFilenameHashMap)
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append "Static Files Generated Successfully For ")
      (stringBuffer.append (storeFront.getName))
      (stringBuffer.append " it used packages ")
      (stringBuffer.append (storeFront.getPackageLocation))
      (stringBuffer.append self.INVENTORY)
      (return (str stringBuffer))
      (except [e Exception]
        (raise e)))
    None)
  (defn generateAll_j1 [self #^ str storeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv stringBuffer (StringMaker))
      (if (is-not storeName None)
        (if (!= (java_compare_to storeName GLOBALS2.GENERATEALLSTORES) 0)
          (do
            (self.searchRequest.setStoreFront (self.storeFronts.getStoreFrontInterface storeName))
            (stringBuffer.append (self.generateAll))
            (stringBuffer.append "<br />"))
          (do
            (setv storeFrontVector (self.storeFronts.getStoreFrontNames))
            (setv size (storeFrontVector.size))
            (for [index (range 0 size)]
              (setv storeName (storeFrontVector.get index))
              (self.searchRequest.setStoreFront (self.storeFronts.getStoreFrontInterface storeName))
              (stringBuffer.append (self.generateAll))
              (stringBuffer.append "<br />"))))
        (return "Generation Failed No Store Specified<br/>"))
      (stringBuffer.append "All Static Pages Generated<br/>")
      (return (str stringBuffer))
      (except [e Exception]
        (raise e)))
    None)
  (defn generateAll [self #* args]
    (setv implementation (__class__.__dict__.get (+ "generateAll_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (generateAll #* args)))))

; from java.util.HashMap import HashMap
; from java.util.HashSet import HashSet
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity import StoreFrontsEntity
; from org.allbinary.data.tables.staticpages.StaticPagesEntity import StaticPagesEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchParams import SearchParams
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.io.AbDataOutputStream import AbDataOutputStream
; from org.allbinary.logic.io.DataOutputStreamFactory import DataOutputStreamFactory
; from org.allbinary.logic.io.InputOutputTypeData import InputOutputTypeData
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.SpecialCharacterUtil import SpecialCharacterUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.string.tokens.UniqueTokens import UniqueTokens
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from views.generic.inventory.InventoryColumnUtil import InventoryColumnUtil
; from views.generic.inventory.InventorySearchUtil import InventorySearchUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

