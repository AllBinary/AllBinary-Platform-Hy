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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
; from javax.xml.transform.URIResolver import URIResolver
(defclass StoreUriResolver [URIResolver]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.uriResolverStrings (URIResolverStrings.getInstance))
    (when (not-in "basicURIResolver" (vars self))
      (setv self.basicURIResolver None))
    (when (not-in "parentTransformInfoInterface" (vars self))
      (setv self.parentTransformInfoInterface None))
    None)
  (defn __init__ [self #^ TransformInfoInterface parentTransformInfoInterface #^ BasicUriResolver basicURIResolver]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (__class__._init_fields self)
    (setv self.parentTransformInfoInterface parentTransformInfoInterface)
    (setv self.basicURIResolver basicURIResolver)
    None)
  (defn resolve [self #^ str href #^ str base]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface [TransformInfoHttpStoreInterface])
    (import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData [TransformInfoTemplateData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (setv transformInfoHttpStoreInterface self.parentTransformInfoInterface)
      (. (stringBuffer.append (URLGLOBALS.getMainPath)) (append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) (append (transformInfoHttpStoreInterface.getStoreName)) (append (. (AbPathData.getInstance) SEPARATOR)) (append href))
      (setv fileAbPath (AbFilePath (str stringBuffer)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XMLLOGGING))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append self.uriResolverStrings.ATTEMPT)
        (stringBuffer.append href)
        (stringBuffer.append self.uriResolverStrings.BASE)
        (stringBuffer.append base)
        (stringBuffer.append self.uriResolverStrings.NEW_PATH)
        (stringBuffer.append (str fileAbPath))
        (stringBuffer.append self.uriResolverStrings.NOTE)
        (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
        (stringBuffer.append self.uriResolverStrings.URL_GLOBAL)
        (stringBuffer.append self.uriResolverStrings.REQUIRED_EXTENSION)
        (stringBuffer.append (self.basicURIResolver.getExtension))
        (self.logUtil.putF (str stringBuffer) self self.uriResolverStrings.RESOLVE))
      (return (StreamSource (. (CryptFileReader (. (TransformInfoTemplateData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoTemplateData.getInstance) ENCRYPTED_EXTENSION)) (getInputStream fileAbPath))))
      (except [e TransformerException]
        (raise e))
      (except [e Exception]
        (raise (TransformerException e))))
    None)
  (defn toString [self]
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (try
      (return (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH)) None) _js "null") "{Store Name if Any}/{import url}"))
      (except [e Exception]
        (return "StoreUriResolver - Does not work without webapp path should be changed")))
    None)
  (defn __str__ [self]
    (return (self.toString))))

; from javax.xml.transform.Source import Source
; from javax.xml.transform.TransformerException import TransformerException
; from javax.xml.transform.stream.StreamSource import StreamSource
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbFilePath import AbFilePath
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface import TransformInfoHttpStoreInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData import TransformInfoTemplateData
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(import org.allbinary.data.tree.dom.URIResolverStrings [URIResolverStrings])
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import typing [Any])

