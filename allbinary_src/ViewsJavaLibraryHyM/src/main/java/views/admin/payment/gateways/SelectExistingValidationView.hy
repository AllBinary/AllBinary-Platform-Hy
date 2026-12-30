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
; package views.admin.payment.gateways
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] SelectExistingValidationView [#* (java_bases HttpStoreComponentView ValidationComponentInterface)]
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    None)
  (defn isValid [self]
    (return True))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (raise (Exception "validationInfo")))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toXmlNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn view [self]
    (import views.admin.payment.gateways.SelectExistingView [SelectExistingView])
    (return (. (SelectExistingView (self.getTransformInfoInterface)) (view))))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

