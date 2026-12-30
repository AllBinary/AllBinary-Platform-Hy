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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase [TransformInfoObjectConfigAndManipulatorFactoryBase])
(defclass [java_inherited_overloads] TransformInfoObjectConfigAndManipulatorFactory [TransformInfoObjectConfigAndManipulatorFactoryBase]
  (setv #^ TransformInfoObjectConfigAndManipulatorFactory instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return TransformInfoObjectConfigAndManipulatorFactory.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn getInstance_j3_1 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ AbPath objectConfigFileAbPath]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv data (. (CryptFileReader (. (TransformInfoObjectConfigData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoObjectConfigData.getInstance) ENCRYPTED_EXTENSION)) (get objectConfigFileAbPath)))
      (return ((if (= (. (type self) __name__) "TransformInfoObjectConfigAndManipulatorFactory") (getattr self "getInstance_j3_2" self.getInstance) self.getInstance) abeClientInformation transformInfoInterface ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) data)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Could Not Load Object Config" (TransformInfoObjectConfigAndManipulatorFactory.getInstance_j0) self.commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig [TransformInfoObjectConfig])
    (import org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig [GenericStoreTransformInfoObjectConfig])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (if (and (is-not transformInfoInterface None) (not (stringValidationUtil.isEmpty (transformInfoInterface.getStoreName))))
        (return (GenericStoreTransformInfoObjectConfig abeClientInformation transformInfoInterface))
        (return (TransformInfoObjectConfig transformInfoInterface)))
      (except [e Exception]
        (setv error "Failed To Get Instance: ")
        (when (is-not transformInfoInterface None)
          (setv error (+ (if (is-not error None) error "null") (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null"))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION (TransformInfoObjectConfigAndManipulatorFactory.getInstance_j0) self.commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance_j3_2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ Document document]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig [TransformInfoObjectConfig])
    (import org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig [GenericStoreTransformInfoObjectConfig])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (if (and (is-not transformInfoInterface None) (not (stringValidationUtil.isEmpty (transformInfoInterface.getStoreName))))
        (return (GenericStoreTransformInfoObjectConfig abeClientInformation transformInfoInterface document))
        (return (TransformInfoObjectConfig transformInfoInterface document)))
      (except [e Exception]
        (setv error "Failed To Get Instance: ")
        (when (is-not transformInfoInterface None)
          (setv error (+ (if (is-not error None) error "null") (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null"))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION (TransformInfoObjectConfigAndManipulatorFactory.getInstance_j0) "getInstance(document)" e))
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "getInstance_j3_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "getInstance_j3_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformInfoObjectConfigAndManipulatorFactory_instance []
  (return (TransformInfoObjectConfigAndManipulatorFactory)))

(lazy_static TransformInfoObjectConfigAndManipulatorFactory "instance" _TransformInfoObjectConfigAndManipulatorFactory_instance)

