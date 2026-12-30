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
; package org.allbinary.business.user.commerce.money.payment.types
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PaymentTypeUtil []
  (setv #^ PaymentTypeUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "PAYMENTGATEWAYFILEPATHSTRING" (vars self))
      (setv self.PAYMENTGATEWAYFILEPATHSTRING None))
    (setv self.SHIPPINGMETHODSFILENAME "paymentGatewayTypes.xml")
    (setv self.defaultName None)
    (setv self.paymentTypeVector (BasicArrayListD))
    None)
  (defn [staticmethod] _static_init []
    None)
  (defn [staticmethod] getInstance []
    (return PaymentTypeUtil.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (setv sep (. (AbPathData.getInstance) SEPARATOR))
    (stringBuffer.append sep)
    (stringBuffer.append "generic")
    (stringBuffer.append sep)
    (stringBuffer.append "user")
    (stringBuffer.append sep)
    (stringBuffer.append "commerce")
    (stringBuffer.append sep)
    (stringBuffer.append "money")
    (stringBuffer.append sep)
    (stringBuffer.append "payment")
    (stringBuffer.append sep)
    (stringBuffer.append "gateway")
    (stringBuffer.append sep)
    (setv self.PAYMENTGATEWAYFILEPATHSTRING (str stringBuffer))
    None)
  (defn add [self #^ PaymentType paymentType]
    (self.paymentTypeVector.add paymentType)
    None)
  (defn get [self #^ str paymentTypeString]
    (setv size (self.paymentTypeVector.size))
    (for [i (range 0 size)]
      (setv paymentType (self.paymentTypeVector.get i))
      (when (= (java_compare_to (. (paymentType.getBasicPaymentType) (getName)) paymentTypeString) 0)
        (return paymentType)))
    (raise (Exception (+ "Unknown PaymentType: " (if (is-not paymentTypeString None) paymentTypeString "null")))))
  (defn initDefault [self #^ str storeName]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData [PaymentGatewaysData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENT))
      (self.logUtil.putF (+ "initDefault Payment: " (if (is-not self.defaultName None) self.defaultName "null")) self "initDefault"))
    (when (. (StringValidationUtil.getInstance) (isEmpty self.defaultName))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (URLGLOBALS.getMainPath))
      (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
      (stringBuffer.append storeName)
      (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
      (stringBuffer.append self.PAYMENTGATEWAYFILEPATHSTRING)
      (setv abPath (AbPath (str stringBuffer) self.SHIPPINGMETHODSFILENAME))
      (setv data (. (CryptFileReader (. (TransformInfoObjectConfigData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoObjectConfigData.getInstance) ENCRYPTED_EXTENSION)) (get abPath)))
      (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) data))
      (setv nodeList (document.getElementsByTagName PaymentGatewaysData.NAME))
      (setv index 0)
      (while (< index (nodeList.getLength))
        (setv node (nodeList.item index))
        (setv defaultPaymentGatewayNode (DomSearchHelper.getNode (. (EntryData.getInstance) DEFAULT) (node.getChildNodes)))
        (setv defaultPaymentGatewayNodeValue (DomNodeHelper.getTextNodeValue defaultPaymentGatewayNode))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENT))
          (self.logUtil.putF (+ "DefaultPaymentGatewayNodeValue: " (if (is-not defaultPaymentGatewayNodeValue None) defaultPaymentGatewayNodeValue "null")) self "initDefault"))
        (when (not (. (StringValidationUtil.getInstance) (isEmpty defaultPaymentGatewayNodeValue)))
          (setv self.defaultName defaultPaymentGatewayNodeValue))
        (+= index 1)))
    None)
  (defn getDefault [self #^ str storeName]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENT))
      (self.logUtil.putF self.commonStrings.START self "getDefault"))
    (self.initDefault storeName)
    (when (not (. (StringValidationUtil.getInstance) (isEmpty self.defaultName)))
      (return (self.get self.defaultName)))
    (raise (Exception (+ "No Default: " (if (is-not self.defaultName None) self.defaultName "null")))))
  (defn isContain [self #^ PaymentType paymentType]
    (return (self.paymentTypeVector.contains paymentType)))
  (defn difference [self #^ BasicArrayList a_PaymentTypeVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv diff (BasicArrayListD))
    (setv size (self.paymentTypeVector.size))
    (for [i (range 0 size)]
      (setv paymentType (self.paymentTypeVector.get i))
      (when (not (a_PaymentTypeVector.contains paymentType))
        (diff.add paymentType)))
    (return diff)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData import PaymentGatewaysData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData import TransformInfoObjectConfigData
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _PaymentTypeUtil_instance []
  (return (PaymentTypeUtil)))

(lazy_static PaymentTypeUtil "instance" _PaymentTypeUtil_instance)
(PaymentTypeUtil._static_init)

