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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttpStore [TransformInfoHttpStore])
(defclass [java_inherited_overloads] TransformInfoHttpStoreNoManipulation [TransformInfoHttpStore]
  (defn __init__ [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (. (super) (__init__ propertiesHashMap pageContext))
    None)
  (defn setObjectConfigFile [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory [TransformInfoObjectConfigNoManipulationFactory])
    (self.setObjectConfigFileName value)
    (self.setObjectConfigInterface (. (TransformInfoObjectConfigNoManipulationFactory.getInstance) (getInstance self (self.getObjectConfigFilePath))))
    None)
  (defn setObjectConfig [self #^ str value]
    (raise (Exception "Should not set from config"))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory import TransformInfoObjectConfigNoManipulationFactory

