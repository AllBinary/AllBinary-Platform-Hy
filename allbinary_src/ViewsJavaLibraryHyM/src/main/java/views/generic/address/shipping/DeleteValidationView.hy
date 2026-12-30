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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.generic.address.shipping.ShippingAddressView [ShippingAddressView])
(defclass [java_inherited_overloads] DeleteValidationView [#* (java_bases ShippingAddressView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "value" None))
    None)
  (defn _init_fields [self]
    (when (not-in "value" (vars self))
      (setv self.value None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv httpTransformInfoInterface (self.getTransformInfoInterface))
    (setv self.value (. (httpTransformInfoInterface.getPageContext) (getRequest) (getParameter StreetAddressData.ID)))
    None)
  (defn isValid [self]
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity [ShippingAddressesEntity])
    (when (is-not (. (self.getWeblisketSession) (getUserName)) None)
      (return False))
    (setv billingAddressesEntity (ShippingAddressesEntity (. (self.getWeblisketSession) (getUserName))))
    (setv self.streetAddress (billingAddressesEntity.get (int self.value)))
    (when (is self.streetAddress None)
      (return False))
    (return (java_predicate self.streetAddress "isValid")))
  (defn validationInfo [self]
    (return (self.streetAddress.validationInfo)))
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

; from org.allbinary.business.user.address.StreetAddressData import StreetAddressData
; from org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity import ShippingAddressesEntity
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

