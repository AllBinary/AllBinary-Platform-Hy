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
; package views.generic.inventory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import views.admin.inventory.listings.InventoryViewSearchInterface [InventoryViewSearchInterface])
(defclass InventorySearch [InventoryViewSearchInterface]
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (when (not-in "searchRequest" (vars self))
      (setv self.searchRequest None))
    None)
  (defn __init__ [self #^ SearchRequest searchRequest]
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.searchRequest searchRequest)
    None)
  (defn searchSingleStaticPage [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.data.tables.staticpages.StaticPagesEntity [StaticPagesEntity])
    (import org.allbinary.logic.control.search.SearchParams [SearchParams])
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv storeFront (self.searchRequest.getStoreFront))
      (setv searchParams (self.searchRequest.getParams))
      (setv columnValueHashMap (searchParams.get))
      (setv file (. (StaticPagesEntity) (getFile (storeFront.getName) (. (Replace "-" (. (CommonSeps.getInstance) SPACE)) (all (columnValueHashMap.get self.basicItemData.KEYWORDS))))))
      (if (. (StringValidationUtil.getInstance) (isEmpty file))
        (return None)
        (do
          (setv stringBuffer (StringMaker))
          (stringBuffer.append (storeFront.getCurrentHostName))
          (stringBuffer.append (storeFront.getCurrentHostNamePath))
          (stringBuffer.append (storeFront.getStaticPath))
          (stringBuffer.append file)
          (stringBuffer.append (. (self.searchRequest.getParams) (getEndPage)))
          (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
          (stringBuffer.append (. (InputOutputTypeData.getInstance) DEFAULT))
          (setv filePath (. (Replace (. (CommonSeps.getInstance) SPACE) "%20") (all (str stringBuffer))))
          (return filePath)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self "searchSingleStaticPage" e))
        (raise (Exception "Failed retrieve Single Product Page Static"))))
    None)
  (defn searchSingleDynamicPage [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv str_ (self.search))
      (return (get str_ (int (. (self.searchRequest.getParams) (getStartPageInt)))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "searchSingleDynamicPage" e))
        (raise (Exception "Failed retrieve Single Product Page Dynamically"))))
    None)
  (defn search [self]
    (import views.generic.inventory.InventorySearchUtil [InventorySearchUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (setv inventorySearchUtil (InventorySearchUtil.getInstance))
    (setv vector (inventorySearchUtil.getBasicItemIdColumn self.searchRequest))
    (return (inventorySearchUtil.search abeClientInformation self.searchRequest vector)))
  (defn getProduct [self #^ str product]
    (import views.generic.inventory.InventorySearchProductUtil [InventorySearchProductUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (return (. (InventorySearchProductUtil.getInstance) (getProduct abeClientInformation self.searchRequest product)))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.data.tables.staticpages.StaticPagesEntity import StaticPagesEntity
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchParams import SearchParams
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.io.InputOutputTypeData import InputOutputTypeData
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

