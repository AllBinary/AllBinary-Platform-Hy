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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] PaymentProcessHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "paymentProcessorComponent" None))
    None)
  (defn _init_fields [self]
    (when (not-in "paymentProcessorComponent" (vars self))
      (setv self.paymentProcessorComponent None))
    None)
  (defn __init__ [self propertiesHashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory [TransformInfoHttpFactory])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import views.admin.payment.PaymentProcessorComponent [PaymentProcessorComponent])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv transformInfoInterface (TransformInfoHttpFactory.getInstance propertiesHashMap pageContext))
    (setv self.paymentProcessorComponent (PaymentProcessorComponent transformInfoInterface))
    None)
  (defn process [self]
    (return (self.paymentProcessorComponent.view))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory import TransformInfoHttpFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from views.admin.payment.PaymentProcessorComponent import PaymentProcessorComponent

