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
; package org.allbinary.logic.communication.http.request
(import __future__ [annotations])
(defclass NameSpaceRequestParam []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "nameSpaceVector" (vars self))
      (setv self.nameSpaceVector None))
    (when (not-in "nameSpacePropertiesHashMap" (vars self))
      (setv self.nameSpacePropertiesHashMap None))
    (when (not-in "value" (vars self))
      (setv self.value None))
    None)
  (defn __init__ [self nameSpace value]
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv self.nameSpaceVector (BasicArrayListD))
    (setv self.nameSpacePropertiesHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv self.value value)
    (setv beginIndex (nameSpace.find NameSpaceRequestParamData.NAME))
    (when (< beginIndex 0)
      (raise (Exception "Not a NameSpaceRequest")))
    (setv packages (cut nameSpace (+ beginIndex (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length NameSpaceRequestParamData.NAME)) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length NameSpaceRequestParamData.SEP))) None None))
    (setv sepTokenizer (Tokenizer NameSpaceRequestParamData.SEP))
    (setv nameSpaceWithPropertiesVector (sepTokenizer.getTokensFromString packages (BasicArrayListD)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "\nSep Tokens: " (str nameSpaceWithPropertiesVector)) self "NameSpaceRequestParam()"))
    (setv nameSpaceAndPropertiesTokenizer (Tokenizer NameSpaceRequestParamData.PROPERTIES))
    (setv packageIndex 0)
    (setv list_ (BasicArrayListD))
    (setv index 0)
    (setv size (nameSpaceWithPropertiesVector.size))
    (while (< index size)
      (setv nameSpaceWithProperties (nameSpaceWithPropertiesVector.get (- (setx index (+ index 1)) 1)))
      (list_.clear)
      (setv nameSpaceAndPropertiesVector (nameSpaceAndPropertiesTokenizer.getTokensFromString nameSpaceWithProperties list_))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
        (self.logUtil.putF (+ "\nPackageName and PackageName Properties Tokens: " (str nameSpaceAndPropertiesVector)) self "NameSpaceRequestParam()"))
      (when (> (nameSpaceAndPropertiesVector.size) 0)
        (setv packageName (nameSpaceAndPropertiesVector.get 0))
        (when (is packageName None)
          (raise (Exception "Package Name Is Null")))
        (self.nameSpaceVector.add packageName)
        (when (> (nameSpaceAndPropertiesVector.size) 1)
          (setv properties (nameSpaceAndPropertiesVector.get 1))
          (setv packagePropertiesHashMap (self.generatePackagePropertiesHashMap properties))
          (self.nameSpacePropertiesHashMap.put (str packageIndex) packagePropertiesHashMap))
        (+= packageIndex 1)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "NameSpace: " (str self.nameSpaceVector)) self "NameSpaceRequestParam()"))
    None)
  (defn getPackages [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "NameSpace: " (str self.nameSpaceVector)) self "getPackages()"))
    (return self.nameSpaceVector))
  (defn getPackageProperties [self packageIndex]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv packagePropertiesHashMap (self.nameSpacePropertiesHashMap.get (str packageIndex)))
    (when (is packagePropertiesHashMap None)
      (setv packagePropertiesHashMap (. (StdUtil.getInstance) (createHashMap))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "Package Properties: " (str packagePropertiesHashMap)) self "getPackagesProperties()"))
    (return packagePropertiesHashMap))
  (defn getValue [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "\nValue: " self.value) self "getValue()"))
    (return self.value))
  (defn generatePackagePropertiesHashMap [self properties]
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParamData [NameSpaceRequestParamData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.tokens.Tokenizer [Tokenizer])
    (import org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData [HtmlNameMathData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv propertiesTokenizer (Tokenizer NameSpaceRequestParamData.PROPERTIESSEPARATOR))
    (setv packagePropertiesHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv propertyVector (propertiesTokenizer.getTokensFromString properties (BasicArrayListD)))
    (setv list_ (BasicArrayListD))
    (setv propertyTokenizer (Tokenizer (. (HtmlNameMathData.getInstance) EQUALS)))
    (setv index 0)
    (setv size (propertyVector.size))
    (while (< index size)
      (setv property (propertyVector.get index))
      (list_.clear)
      (setv propertyNameValueVector (propertyTokenizer.getTokensFromString property list_))
      (setv index2 0)
      (while (< index2 (propertyNameValueVector.size))
        (setv propertyName (propertyNameValueVector.get (- (setx index2 (+ index2 1)) 1)))
        (if (> (propertyNameValueVector.size) 1)
          (do
            (setv propertyValue (propertyNameValueVector.get (- (setx index2 (+ index2 1)) 1)))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF (+ "\nProperty Name: " propertyName "\nProperty Value: " propertyValue) self "generatePackagePropertiesHashMap()"))
            (packagePropertiesHashMap.put propertyName propertyValue))
          (packagePropertiesHashMap.put propertyName (. (StringUtil.getInstance) EMPTY_STRING)))))
    (return packagePropertiesHashMap)))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.tokens.Tokenizer import Tokenizer
; from org.allbinary.logic.visual.dhtml.html.name.HtmlNameMathData import HtmlNameMathData
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

