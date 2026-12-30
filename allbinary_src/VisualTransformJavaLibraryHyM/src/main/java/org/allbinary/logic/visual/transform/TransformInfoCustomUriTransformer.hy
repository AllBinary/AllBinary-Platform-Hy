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
; package org.allbinary.logic.visual.transform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.BasicTransformer [BasicTransformer])
(defclass [java_inherited_overloads] TransformInfoCustomUriTransformer [BasicTransformer]
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.data.tree.dom.BasicUriResolver [BasicUriResolver])
    (import org.allbinary.data.tree.dom.CustomUriResolver [CustomUriResolver])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory [TransformInfoObjectConfigAndManipulatorFactory])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (. (super) (__init__ abeClientInformation transformInfoInterface))
    (setv transformInfoObjectConfigInterface (. (TransformInfoObjectConfigAndManipulatorFactory.getInstance) (getInstance abeClientInformation transformInfoInterface)))
    (self.setURIResolver (CustomUriResolver (transformInfoObjectConfigInterface.getImportUriPath) (self.getURIResolver)))
    None))

; from javax.xml.transform.URIResolver import URIResolver
; from org.allbinary.data.tree.dom.BasicUriResolver import BasicUriResolver
; from org.allbinary.data.tree.dom.CustomUriResolver import CustomUriResolver
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory import TransformInfoObjectConfigAndManipulatorFactory
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface

