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
; package org.allbinary.business.user.commerce.money.tax
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TaxFactory []
  (setv #^ TaxFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.TAXATIONFILENAME "taxationMethod.xml")
    None)
  (defn [staticmethod] getInstance_j0 []
    (return TaxFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.money.tax.components.TaxData [TaxData])
    (import org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule [SimpleStateTaxModule])
    (import org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface [TaxModuleInterface])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getMainPath))
    (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
    (stringBuffer.append (storeFrontInterface.getName))
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (stringBuffer.append "generic")
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (stringBuffer.append "taxes")
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv abPath (AbPath (str stringBuffer) self.TAXATIONFILENAME))
    (setv transformInfoObjectConfigData (TransformInfoObjectConfigData.getInstance))
    (setv data (. (CryptFileReader transformInfoObjectConfigData.UNCRYPTED_EXTENSION transformInfoObjectConfigData.ENCRYPTED_EXTENSION) (get abPath)))
    (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) data))
    (setv taxNameNodeList (document.getElementsByTagName TaxData.NAME))
    (setv index 0)
    (while (< index (taxNameNodeList.getLength))
      (setv node (taxNameNodeList.item index))
      (setv nodeList (node.getChildNodes))
      (if (is-not nodeList None)
        (do
          (setv classNameNode (DomSearchHelper.getNode DynamicObjectData.NAME nodeList))
          (if (is-not classNameNode None)
            (do
              (setv className (DomNodeHelper.getTextNodeValue classNameNode))
              (return (. (AbeFactory.getInstance) (getInstance abeClientInformation className))))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAX))
              (self.logUtil.putF "Class Node Null" self self.commonStrings.GET_INSTANCE))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAX))
          (self.logUtil.putF "Tax Name Node Node Children" self self.commonStrings.GET_INSTANCE)))
      (+= index 1))
    (return (SimpleStateTaxModule)))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.business.DynamicObjectData import DynamicObjectData
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.money.tax.components.TaxData import TaxData
; from org.allbinary.business.user.commerce.money.tax.modules.SimpleStateTaxModule import SimpleStateTaxModule
; from org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface import TaxModuleInterface
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData import TransformInfoObjectConfigData
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TaxFactory_instance []
  (return (TaxFactory)))

(lazy_static TaxFactory "instance" _TaxFactory_instance)

