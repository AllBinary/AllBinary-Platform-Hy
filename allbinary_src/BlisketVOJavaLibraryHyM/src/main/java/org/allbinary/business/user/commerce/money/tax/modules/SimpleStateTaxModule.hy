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
; package org.allbinary.business.user.commerce.money.tax.modules
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface [TaxModuleInterface])
(defclass SimpleStateTaxModule [TaxModuleInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "streetAddress" (vars self))
      (setv self.streetAddress None))
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    (setv self.ALL (. (CommonPhoneStrings.getInstance) STAR))
    (setv self.STATETAXPATH "/generic/taxes/")
    (setv self.STATETAXFILE "stateTaxation.xml")
    (when (not-in "document" (vars self))
      (setv self.document None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getTaxRate [self #^ StreetAddress streetAddress #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.commerce.money.tax.components.TaxData [TaxData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv self.streetAddress streetAddress)
    (setv self.storeFrontInterface storeFrontInterface)
    (setv fileAbPath (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null") (if (is-not (setx _js (self.storeFrontInterface.getName)) None) _js "null") (if (is-not self.STATETAXPATH None) self.STATETAXPATH "null")) self.STATETAXFILE))
    (setv data (. (CryptFileReader (. (TransformInfoObjectConfigData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoObjectConfigData.getInstance) ENCRYPTED_EXTENSION)) (get fileAbPath)))
    (setv self.document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) data))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAX))
      (self.logUtil.putF (+ "Tax Doc: " (if (is-not (setx _js (XmlDocumentHelper.toString self.document)) None) _js "null")) self "getTaxRate"))
    (setv state (self.streetAddress.getState))
    (setv country (self.streetAddress.getCountry))
    (setv state (state.upper))
    (setv nodeList (self.document.getElementsByTagName TaxData.NAME))
    (for [index (range 0 (nodeList.getLength))]
      (setv node (nodeList.item index))
      (setv taxNodeChildren (node.getChildNodes))
      (setv streetAddressNode (DomSearchHelper.getNode StreetAddressData.NAME taxNodeChildren))
      (setv taxableStreetAddress (StreetAddress streetAddressNode))
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (when (and (not (stringValidationUtil.isEmpty country)) (not (stringValidationUtil.isEmpty (taxableStreetAddress.getCountry))) (= (java_compare_to country (taxableStreetAddress.getCountry)) 0))
        (when (and (is-not state None) (is-not (taxableStreetAddress.getState) None) (= (java_compare_to state (taxableStreetAddress.getState)) 0))
          (setv rateNode (DomSearchHelper.getNode TaxData.RATE taxNodeChildren))
          (setv taxRate (DomNodeHelper.getTextNodeValue rateNode))
          (setv taxRateFloat (float (* (float (float taxRate)) 0.01)))
          (return taxRateFloat))))
    (return (float 0)))
  (defn isValid [self #^ StreetAddress streetAddress #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.commerce.money.tax.components.TaxData [TaxData])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv self.streetAddress streetAddress)
      (setv self.storeFrontInterface storeFrontInterface)
      (setv fileAbPath (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null") (if (is-not (setx _js (self.storeFrontInterface.getName)) None) _js "null") (if (is-not self.STATETAXPATH None) self.STATETAXPATH "null")) self.STATETAXFILE))
      (setv data (. (CryptFileReader (. (TransformInfoObjectConfigData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoObjectConfigData.getInstance) ENCRYPTED_EXTENSION)) (get fileAbPath)))
      (setv self.document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) data))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAX))
        (self.logUtil.putF (+ "Tax Doc: " (if (is-not (setx _js (XmlDocumentHelper.toString self.document)) None) _js "null")) self self.commonStrings.IS_VALID))
      (setv country (self.streetAddress.getCountry))
      (setv rootNode (. (self.document.getElementsByTagName (. (TransformInfoObjectConfigData.getInstance) NAME)) (item 0)))
      (setv nodeList (self.document.getElementsByTagName TaxData.NAME))
      (setv index 0)
      (while (< index (nodeList.getLength))
        (setv node (nodeList.item index))
        (setv taxNodeChildren (node.getChildNodes))
        (setv streetAddressNode (DomSearchHelper.getNode StreetAddressData.NAME taxNodeChildren))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAX))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "StreetAddress Node: ")
          (stringBuffer.append (streetAddressNode.getNodeName))
          (stringBuffer.append " Value: ")
          (stringBuffer.append (streetAddressNode.getNodeValue))
          (stringBuffer.append " Number Of Children: ")
          (stringBuffer.appendint (int (. (streetAddressNode.getChildNodes) (getLength))))
          (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
        (setv taxableStreetAddress (StreetAddress streetAddressNode))
        (setv stringValidationUtil (StringValidationUtil.getInstance))
        (when (and (not (stringValidationUtil.isEmpty country)) (not (stringValidationUtil.isEmpty (taxableStreetAddress.getCountry))) (= (java_compare_to (taxableStreetAddress.getCountry) self.ALL) 0))
          (return True))
        (when (and (not (stringValidationUtil.isEmpty country)) (not (stringValidationUtil.isEmpty (taxableStreetAddress.getCountry))) (= (java_compare_to country (taxableStreetAddress.getCountry)) 0))
          (setv state (self.streetAddress.getState))
          (when (is-not state None)
            (return True)))
        (+= index 1))
      (return False)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to validate" self self.commonStrings.IS_VALID e))
        (return False)))
    None))

; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.address.StreetAddressData import StreetAddressData
; from org.allbinary.business.user.commerce.money.tax.components.TaxData import TaxData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData import TransformInfoObjectConfigData
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

