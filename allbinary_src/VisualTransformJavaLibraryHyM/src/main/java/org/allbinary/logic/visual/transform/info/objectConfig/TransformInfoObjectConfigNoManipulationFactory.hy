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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformInfoObjectConfigNoManipulationFactory []
  (setv #^ TransformInfoObjectConfigNoManipulationFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return TransformInfoObjectConfigNoManipulationFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j2 [self #^ TransformInfoInterface transformInfoInterface #^ AbPath objectConfigFileAbPath]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig [TransformInfoObjectConfig])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv transformInfoObjectConfigData (TransformInfoObjectConfigData.getInstance))
      (setv data (. (CryptFileReader transformInfoObjectConfigData.UNCRYPTED_EXTENSION (. (transformInfoObjectConfigData.getInstance) ENCRYPTED_EXTENSION)) (get objectConfigFileAbPath)))
      (return (TransformInfoObjectConfig transformInfoInterface ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) data)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Could Not Load Object Config" self commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformInfoObjectConfigNoManipulationFactory_instance []
  (return (TransformInfoObjectConfigNoManipulationFactory)))

(lazy_static TransformInfoObjectConfigNoManipulationFactory "instance" _TransformInfoObjectConfigNoManipulationFactory_instance)

