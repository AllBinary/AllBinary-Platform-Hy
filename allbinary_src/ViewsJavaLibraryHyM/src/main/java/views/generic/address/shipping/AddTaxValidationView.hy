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
; package views.generic.address.shipping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.generic.address.shipping.ShippingAddressView [ShippingAddressView])
(defclass [java_inherited_overloads] AddTaxValidationView [#* (java_bases ShippingAddressView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn isValid [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.ShippingAddressData [ShippingAddressData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.commerce.money.tax.TaxFactory [TaxFactory])
    (import org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface [TaxModuleInterface])
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity [ShippingAddressesEntity])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv self.streetAddress (StreetAddress (self.getRequest)))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getTransformInfoInterface) (getStoreName))))
      (setv taxInterface (. (TaxFactory.getInstance) (getInstance self.abeClientInformation storeFrontInterface)))
      (when (is taxInterface None)
        (return False))
      (when (= (taxInterface.isValid self.streetAddress storeFrontInterface) False)
        (return False))
      (setv billingAddressesEntity (ShippingAddressesEntity (. (self.getWeblisketSession) (getUserName))))
      (setv streetAddressList (billingAddressesEntity.get))
      (when (is streetAddressList None)
        (return False))
      (setv size (streetAddressList.size))
      (for [index (range 0 size)]
        (setv aStreetAddress (streetAddressList.get index))
        (when (= (java_compare_to (aStreetAddress.getName) ShippingAddressData.TAX) 0)
          (return False)))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to validate" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.ShippingAddressData [ShippingAddressData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.commerce.money.tax.TaxFactory [TaxFactory])
    (import org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface [TaxModuleInterface])
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity [ShippingAddressesEntity])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getTransformInfoInterface) (getStoreName))))
      (setv taxInterface (. (TaxFactory.getInstance) (getInstance self.abeClientInformation storeFrontInterface)))
      (if (is taxInterface None)
        (stringBuffer.append "Unable to Load Tax Component<br/>")
        (when (= (taxInterface.isValid self.streetAddress storeFrontInterface) False)
          (stringBuffer.append "Unable to validate address with Tax Component<br/>")))
      (setv billingAddressesEntity (ShippingAddressesEntity (. (self.getWeblisketSession) (getUserName))))
      (setv streetAddressList (billingAddressesEntity.get))
      (setv size (streetAddressList.size))
      (for [index (range 0 size)]
        (setv aStreetAddress (streetAddressList.get index))
        (when (= (java_compare_to (aStreetAddress.getName) ShippingAddressData.TAX) 0)
          (stringBuffer.append "Not a valid tax location<br/>")))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to create validateInfo" self "validationInfo()" e))
        (return "Error Creating ValidationInfo")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.address.ShippingAddressData import ShippingAddressData
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.money.tax.TaxFactory import TaxFactory
; from org.allbinary.business.user.commerce.money.tax.modules.TaxModuleInterface import TaxModuleInterface
; from org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity import ShippingAddressesEntity
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

