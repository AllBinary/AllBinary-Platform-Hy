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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InventorySearchProductUtil []
  (setv #^ InventorySearchProductUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.ITEM_NOT_FOUND "Item Not Found.")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return InventorySearchProductUtil.instance))
  (defn getProduct [self #^ AbeClientInformationInterface abeClientInformation #^ SearchRequest searchRequest #^ str product]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemView [BasicItemView])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.control.search.SearchRequest [SearchRequest])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.StoreTransformer [StoreTransformer])
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (import org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory [TransformStoreDocumentFactory])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch [TransformInfoHttpSearch])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv inventoryEntityInterface (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
      (setv itemInterface (inventoryEntityInterface.getItem product))
      (if (is-not itemInterface None)
        (do
          (setv viewDocumentInterface (TransformStoreDocumentFactory.getInstance searchRequest))
          (. (viewDocumentInterface.getBaseNode) (appendChild (. (BasicItemView itemInterface (BasicArrayListD)) (toXmlNode (viewDocumentInterface.getDoc)))))
          (setv success (XmlDocumentHelper.toString (viewDocumentInterface.getDoc)))
          (setv outputStr (. (StoreTransformer abeClientInformation (TransformInfoHttpSearch searchRequest)) (translate success)))
          (return outputStr))
        (return self.ITEM_NOT_FOUND))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRODUCTSEARCHLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "getProduct" e))
        (raise (Exception "Failed to getProduct"))))
    None))

; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.inventory.item.BasicItemView import BasicItemView
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchRequest import SearchRequest
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.StoreTransformer import StoreTransformer
; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface
; from org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory import TransformStoreDocumentFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch import TransformInfoHttpSearch
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _InventorySearchProductUtil_instance []
  (return (InventorySearchProductUtil)))

(lazy_static InventorySearchProductUtil "instance" _InventorySearchProductUtil_instance)

