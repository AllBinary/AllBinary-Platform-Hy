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
; package org.allbinary.business.user.commerce.shipping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static_block])
(defclass ShippingMethodsFactory []
  (setv #^ str SHIPPINGMETHODSFILEPATHSTRING None)
  (setv #^ str SHIPPINGMETHODSFILENAME "shippingMethods.xml")
  (defn _init_fields [self]
    (when (not-in "defaultShippingMethodInterface" (vars self))
      (setv self.defaultShippingMethodInterface None))
    (when (not-in "document" (vars self))
      (setv self.document None))
    (when (not-in "shippingVector" (vars self))
      (setv self.shippingVector None))
    None)
  (defn [staticmethod] _static_init []
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv sep (. (AbPathData.getInstance) SEPARATOR))
    (stringBuffer.append sep)
    (stringBuffer.append "generic")
    (stringBuffer.append sep)
    (stringBuffer.append "shipping")
    (stringBuffer.append sep)
    (setv ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING (str stringBuffer))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodsData [ShippingMethodsData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView [BasicWeightShippingModuleView])
    (import org.allbinary.business.user.commerce.shipping.modules.NoShippingModuleView [NoShippingModuleView])
    (import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface [ShippingInterface])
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
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (setv sep (. (AbPathData.getInstance) SEPARATOR))
    (stringBuffer.append (URLGLOBALS.getMainPath))
    (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
    (stringBuffer.append (storeFrontInterface.getName))
    (stringBuffer.append sep)
    (stringBuffer.append ShippingMethodsFactory.SHIPPINGMETHODSFILEPATHSTRING)
    (setv abPath (AbPath (str stringBuffer) ShippingMethodsFactory.SHIPPINGMETHODSFILENAME))
    (setv data (. (CryptFileReader (. (TransformInfoObjectConfigData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoObjectConfigData.getInstance) ENCRYPTED_EXTENSION)) (get abPath)))
    (setv self.document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) data))
    (setv self.shippingVector (BasicArrayListD))
    (setv nodeList (self.document.getElementsByTagName ShippingMethodsData.NAME))
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv node (nodeList.item index))
      (setv shippingMethodNodeChildren (node.getChildNodes))
      (setv shippingMethodNameNode (DomSearchHelper.getNode ShippingMethodData.NAME shippingMethodNodeChildren))
      (setv classNameNode (DomSearchHelper.getNode DynamicObjectData.NAME (shippingMethodNameNode.getChildNodes)))
      (setv shippingMethodClassName (DomNodeHelper.getTextNodeValue classNameNode))
      (setv shippingMethodInterface (. (AbeFactory.getInstance) (getInstance abeClientInformation shippingMethodClassName)))
      (self.shippingVector.add shippingMethodInterface)
      (setv defaultShippingMethodNameNode (DomSearchHelper.getNode ShippingMethodData.DEFAULT (shippingMethodNameNode.getChildNodes)))
      (setv defaultShippingMethodNameNodeValue (DomNodeHelper.getTextNodeValue defaultShippingMethodNameNode))
      (when (and (is-not defaultShippingMethodNameNodeValue None) (= (java_compare_to defaultShippingMethodNameNodeValue ShippingMethodData.DEFAULT) 0))
        (setv self.defaultShippingMethodInterface shippingMethodInterface))
      (+= index 1))
    (when (< (self.shippingVector.size) 1)
      (setv self.defaultShippingMethodInterface (BasicWeightShippingModuleView))
      (self.shippingVector.add self.defaultShippingMethodInterface)
      (self.shippingVector.add (NoShippingModuleView)))
    None)
  (defn getInstance [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.shippingVector))
  (defn getDefaultInstance [self]
    (import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface [ShippingInterface])
    (return self.defaultShippingMethodInterface)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.DynamicObjectData import DynamicObjectData
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView import BasicWeightShippingModuleView
; from org.allbinary.business.user.commerce.shipping.modules.NoShippingModuleView import NoShippingModuleView
; from org.allbinary.business.user.commerce.shipping.modules.ShippingInterface import ShippingInterface
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData import TransformInfoObjectConfigData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
(lazy_static_block ShippingMethodsFactory #("SHIPPINGMETHODSFILEPATHSTRING") ShippingMethodsFactory._static_init)

