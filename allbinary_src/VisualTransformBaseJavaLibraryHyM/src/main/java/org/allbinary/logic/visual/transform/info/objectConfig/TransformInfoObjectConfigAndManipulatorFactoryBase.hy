; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryInterface [TransformInfoObjectConfigAndManipulatorFactoryInterface])
(defclass TransformInfoObjectConfigAndManipulatorFactoryBase [TransformInfoObjectConfigAndManipulatorFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j3_1 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ AbPath objectConfigFileAbPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (raise (RuntimeError)))
  (defn getInstance_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (raise (RuntimeError)))
  (defn getInstance_j3_2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ Document document]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (raise (RuntimeError)))
  (defn getInstance [self #* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "getInstance_j3_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "getInstance_j3_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document

