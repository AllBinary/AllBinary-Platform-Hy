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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InventorySearchUtil []
  (setv #^ InventorySearchUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonPhoneStrings (CommonPhoneStrings.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return InventorySearchUtil.instance))
  (defn getBasicItemIdColumn [self #^ SearchRequest searchRequest]
    (import views.generic.inventory.InventoryColumnUtil [InventoryColumnUtil])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv inventoryEntityInterface (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
    (setv storeFrontInterface (searchRequest.getStoreFront))
    (setv inventorySearchUtil (InventoryColumnUtil.getInstance))
    (setv column (inventorySearchUtil.getColumnWhereLike inventoryEntityInterface (storeFrontInterface.getCategoryPath) self.basicItemData.ID))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF (+ "Number Of Items Found: " (str (column.size))) self "search"))
    (setv subStoreVector (storeFrontInterface.getSubStores))
    (setv size (subStoreVector.size))
    (for [index (range 0 size)]
      (setv subStore (subStoreVector.get index))
      (setv substoreIdColumn (inventorySearchUtil.getColumnWhereLike inventoryEntityInterface subStore self.basicItemData.ID))
      (column.addAllList substoreIdColumn))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF (+ "Number Of Items Found Including SubStores: " (str (column.size))) self "search"))
    (return column))
  (defn getNoResults [self #^ TransformDocumentInterface viewDocumentInterface #^ Node inventoryNode]
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (inventoryNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) (viewDocumentInterface.getDoc) SearchData.TOTAL_NUMBER_PAGES self.commonPhoneStrings.ZERO))
    (inventoryNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) (viewDocumentInterface.getDoc) SearchData.TOTAL_NUMBER_ITEMS self.commonPhoneStrings.ZERO))
    (setv success (XmlDocumentHelper.toString (viewDocumentInterface.getDoc)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGING))
      (self.logUtil.putF (+ "No Results Xml: " (if (is-not success None) success "null")) self "search"))
    (return success))
  (defn search [self #^ AbeClientInformationInterface abeClientInformation #^ SearchRequest searchRequest #^ BasicArrayList column]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.InventoryData [InventoryData])
    (import org.allbinary.business.user.commerce.inventory.basket.BasketData [BasketData])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemView [BasicItemView])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.control.search.SearchParams [SearchParams])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.StoreTransformer [StoreTransformer])
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (import org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory [TransformStoreDocumentFactory])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch [TransformInfoHttpSearch])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv inventoryEntityInterface (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
      (setv searchParams (searchRequest.getParams))
      (setv startPage (int (searchParams.getStartPageInt)))
      (setv endPage (int (searchParams.getEndPageInt)))
      (setv pageLength (int (searchParams.getLengthInt)))
      (setv savedPagesInRange 0)
      (setv columnValueHashMap (searchParams.get))
      (setv keyword (. (Replace "-" (. (CommonSeps.getInstance) SPACE)) (all (columnValueHashMap.get self.basicItemData.KEYWORDS))))
      (when (. (StringValidationUtil.getInstance) (isEmpty keyword))
        (return None))
      (setv stringBuffer (StringMaker))
      (if (>= startPage 0)
        (do
          (when (= pageLength 0)
            (setv pageLength SearchData.DEFAULT_PAGE_LENGTH))
          (setv MAXPAGES 100)
          (setv productListingPages (* [None] MAXPAGES))
          (setv documents (* [None] MAXPAGES))
          (setv inventoryNodes (* [None] MAXPAGES))
          (setv keyword (keyword.upper))
          (setv lastPage (- 1))
          (setv numberOfResultsOnCurrentPage 0)
          (setv numberOfResults 0)
          (setv viewDocumentInterface (TransformStoreDocumentFactory.getInstance searchRequest))
          (setv inventoryNode (. (viewDocumentInterface.getDoc) (createElement InventoryData.INVENTORY)))
          (. (viewDocumentInterface.getBaseNode) (appendChild inventoryNode))
          (inventoryNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) (viewDocumentInterface.getDoc) SearchData.PAGE (str (int startPage))))
          (when (is-not (searchRequest.getFileBaseName) None)
            (inventoryNode.appendChild (searchRequest.getFileBaseNameNode (viewDocumentInterface.getDoc))))
          (setv currentPage (- 1))
          (setv size (column.size))
          (for [index (range 0 size)]
            (setv product (java_new_string (column.get index)))
            (setv itemInterface (inventoryEntityInterface.getItem product))
            (setv keywords (itemInterface.getKeywords))
            (setv keywords (keywords.upper))
            (when (!= (keywords.find keyword) (- 1))
              (when (and (>= (if (and (<= (setx _jw (+ currentPage 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) startPage) (<= (if (and (<= (setx _jw (+ currentPage 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) endPage))
                (setv itemNode (. (BasicItemView itemInterface (BasicArrayListD)) (toXmlNode (viewDocumentInterface.getDoc))))
                (itemNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) (viewDocumentInterface.getDoc) BasketData.ITEMTOTALINBASKET self.commonPhoneStrings.ONE))
                (inventoryNode.appendChild (itemNode.cloneNode True)))
              (setv currentPage (if (and (<= (setx _jw (- (java_idiv (if (and (<= (setx _jw (+ numberOfResults 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) pageLength) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
              (setv numberOfResultsOnCurrentPage (if (!= numberOfResultsOnCurrentPage 2147483647) (+ numberOfResultsOnCurrentPage 1) (- 2147483648)))
              (when (< lastPage currentPage)
                (when (and (>= currentPage startPage) (<= currentPage endPage))
                  (inventoryNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) (viewDocumentInterface.getDoc) SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE (str (int numberOfResultsOnCurrentPage))))
                  (setv (get documents currentPage) (viewDocumentInterface.getDoc))
                  (setv (get inventoryNodes currentPage) inventoryNode)
                  (setv savedPagesInRange (if (!= savedPagesInRange 2147483647) (+ savedPagesInRange 1) (- 2147483648)))
                  (setv viewDocumentInterface (TransformStoreDocumentFactory.getInstance searchRequest))
                  (setv inventoryNode (. (viewDocumentInterface.getDoc) (createElement InventoryData.INVENTORY)))
                  (. (viewDocumentInterface.getBaseNode) (appendChild inventoryNode))
                  (inventoryNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) (viewDocumentInterface.getDoc) SearchData.PAGE (str (int (if (and (<= (setx _jw (+ currentPage 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
                  (when (is-not (searchRequest.getFileBaseName) None)
                    (inventoryNode.appendChild (searchRequest.getFileBaseNameNode (viewDocumentInterface.getDoc)))))
                (setv lastPage currentPage)
                (setv numberOfResultsOnCurrentPage 0))
              (setv numberOfResults (if (!= numberOfResults 2147483647) (+ numberOfResults 1) (- 2147483648)))
              (when (>= lastPage (if (and (<= (setx _jw (- MAXPAGES 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
                (break))))
          (when (and (> numberOfResultsOnCurrentPage 0) (and (>= (if (and (<= (setx _jw (+ currentPage 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) startPage) (<= (if (and (<= (setx _jw (+ currentPage 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) endPage)))
            (inventoryNode.appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) (viewDocumentInterface.getDoc) SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE (str (int (if (and (<= (setx _jw (- numberOfResultsOnCurrentPage 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
            (setv (get documents (+ lastPage 1)) (viewDocumentInterface.getDoc))
            (setv (get inventoryNodes (+ lastPage 1)) inventoryNode)
            (setv savedPagesInRange (if (!= savedPagesInRange 2147483647) (+ savedPagesInRange 1) (- 2147483648))))
          (when (> numberOfResultsOnCurrentPage 0)
            (setv lastPage (if (!= lastPage 2147483647) (+ lastPage 1) (- 2147483648))))
          (when (> endPage (if (and (<= (setx _jw (- MAXPAGES 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (setv endPage (if (and (<= (setx _jw (- MAXPAGES 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (for [index (range startPage (+ endPage 1))]
            (when (<= index lastPage)
              (setv tempDocument (get documents index))
              (. (get inventoryNodes index) (appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) tempDocument SearchData.TOTAL_NUMBER_PAGES (str (int (if (and (<= (setx _jw (+ lastPage 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))))
              (. (get inventoryNodes index) (appendChild ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) tempDocument SearchData.TOTAL_NUMBER_ITEMS (str (int numberOfResults)))))
              (for [pageIndex (range 0 (+ lastPage 1))]
                (stringBuffer.delete 0 (stringBuffer.length))
                (stringBuffer.append (searchRequest.getFileBaseName))
                (if (> (stringBuffer.length) 0)
                  (do
                    (when (!= pageIndex 0)
                      (stringBuffer.append (java_str pageIndex)))
                    (. (get inventoryNodes index) (appendChild ((getattr ModDomHelper "createNameValueNodes_j4_1" ModDomHelper.createNameValueNodes) tempDocument SearchData.PAGE_INFO (java_str pageIndex) (str stringBuffer)))))
                  (. (get inventoryNodes index) (appendChild ((getattr ModDomHelper "createNameValueNodes_j4_1" ModDomHelper.createNameValueNodes) tempDocument SearchData.PAGE_INFO (java_str pageIndex) SearchData.SEARCH)))))
              (setv success (XmlDocumentHelper.toString tempDocument))
              (setv (get productListingPages index) (. (StoreTransformer abeClientInformation (TransformInfoHttpSearch searchRequest)) (translate success)))))
          (when (= savedPagesInRange 0)
            (setv result (self.getNoResults viewDocumentInterface inventoryNode))
            (setv (get productListingPages 0) (. (StoreTransformer abeClientInformation (TransformInfoHttpSearch searchRequest)) (translate result))))
          (return productListingPages))
        (return None))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "search" e))
        (return None)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.InventoryData import InventoryData
; from org.allbinary.business.user.commerce.inventory.basket.BasketData import BasketData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.business.user.commerce.inventory.item.BasicItemView import BasicItemView
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchData import SearchData
; from org.allbinary.logic.control.search.SearchParams import SearchParams
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.StoreTransformer import StoreTransformer
; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface
; from org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory import TransformStoreDocumentFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch import TransformInfoHttpSearch
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _InventorySearchUtil_instance []
  (return (InventorySearchUtil)))

(lazy_static InventorySearchUtil "instance" _InventorySearchUtil_instance)

