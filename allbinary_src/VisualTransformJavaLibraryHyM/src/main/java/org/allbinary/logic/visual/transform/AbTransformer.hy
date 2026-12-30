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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.transform.BasicTransformerInterface [BasicTransformerInterface])
(defclass AbTransformer [BasicTransformerInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    (when (not-in "inputStream" (vars self))
      (setv self.inputStream None))
    (when (not-in "uriResolver" (vars self))
      (setv self.uriResolver None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    None)
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return self.transformInfoInterface))
  (defn setInputStream [self #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (setv self.inputStream inputStream)
    None)
  (defn setURIResolver [self #^ URIResolver uriResolver]
    (setv self.uriResolver uriResolver)
    None)
  (defn getInputStream [self]
    (import java.io.InputStream [InputStream])
    (return self.inputStream))
  (defn getURIResolver [self]
    (return self.uriResolver))
  (defn getStreamSource [self]
    (return (StreamSource (self.getInputStream))))
  (defn translate [self #^ str xmlDocumentStr]
    (import org.allbinary.data.tree.dom.XslHelper [XslHelper])
    (import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator [TransformInfoObjectConfigGenerator])
    (import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory [TransformInfoObjectConfigGeneratorFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XMLLOGGING))
        (self.logUtil.putF (+ "xml: \n" (if (is-not xmlDocumentStr None) xmlDocumentStr "null")) self "translate(String xmlDocumentStr)"))
      (when (is (self.getURIResolver) None)
        (raise (Exception "No URIResolver")))
      (setv result (. (XslHelper.getInstance) (translate (self.getURIResolver) (StreamSource (self.getInputStream)) (StreamSource (StringBufferInputStream xmlDocumentStr)))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGING))
        (self.logUtil.putF (+ "translated xml: " (if (is-not result None) result "null")) self "translate(String xmlDocumentStr)"))
      (setv transformInfoObjectConfigGeneratorInterface (. (TransformInfoObjectConfigGeneratorFactory.getInstance) (getInstance (self.getTransformInfoInterface))))
      (return (transformInfoObjectConfigGeneratorInterface.process result))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put (self.transformInfoInterface.log) self "translate(document)" e))
        (raise e)))
    None))

; from java.io.InputStream import InputStream
; from java.io.StringBufferInputStream import StringBufferInputStream
; from javax.xml.transform.URIResolver import URIResolver
; from javax.xml.transform.stream.StreamSource import StreamSource
; from org.allbinary.data.tree.dom.XslHelper import XslHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator import TransformInfoObjectConfigGenerator
; from org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory import TransformInfoObjectConfigGeneratorFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

