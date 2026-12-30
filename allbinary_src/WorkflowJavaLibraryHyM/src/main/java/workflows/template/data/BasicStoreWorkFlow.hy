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
; package workflows.template.data
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.workflow.StoreWorkFlowInterface [StoreWorkFlowInterface])
(import workflows.template.data.BasicWorkFlow [BasicWorkFlow])
(defclass [java_inherited_overloads] BasicStoreWorkFlow [#* (java_bases BasicWorkFlow StoreWorkFlowInterface)]
  (defn __init__ [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (. (super) (__init__ propertiesHashMap pageContext))
    None)
  (defn getStoreName [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (return (. (self.getPropertiesHashMap) (get (. (StoreFrontData.getInstance) NAME))))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData

