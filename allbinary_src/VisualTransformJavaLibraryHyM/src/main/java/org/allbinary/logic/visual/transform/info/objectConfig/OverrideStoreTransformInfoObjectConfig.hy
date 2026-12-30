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
; package org.allbinary.logic.visual.transform.info.objectConfig
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig [GenericStoreTransformInfoObjectConfig])
(defclass [java_inherited_overloads] OverrideStoreTransformInfoObjectConfig [GenericStoreTransformInfoObjectConfig]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args)
      (= (len args) 4)
        (__class__._constructor4 self #* args))
    None)
  (defn _constructor2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ abeClientInformation transformInfoInterface))
    None)
  (defn _constructor3 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ Document document]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (. (super) (__init__ abeClientInformation transformInfoInterface document))
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn _constructor4 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ str name #^ str type_]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ abeClientInformation transformInfoInterface name type_))
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn generate [self #^ Document objectConfigDocument]
    (import org.w3c.dom.Document [Document])
    (setv newObjectConfigDocument (java_super_call (super) "generate" objectConfigDocument))
    (return newObjectConfigDocument)))

; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document

