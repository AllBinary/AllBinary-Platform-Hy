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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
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
  (defn __init__ [self #^ str nameSpace #^ str value]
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
    (setv packages (java_substring nameSpace (if (and (<= (setx _jw (+ beginIndex (len NameSpaceRequestParamData.NAME) (len NameSpaceRequestParamData.SEP))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv sepTokenizer (Tokenizer NameSpaceRequestParamData.SEP))
    (setv nameSpaceWithPropertiesVector (sepTokenizer.getTokensFromString packages (BasicArrayListD)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "\nSep Tokens: " (if (is-not (setx _js (str nameSpaceWithPropertiesVector)) None) _js "null")) self "NameSpaceRequestParam()"))
    (setv nameSpaceAndPropertiesTokenizer (Tokenizer NameSpaceRequestParamData.PROPERTIES))
    (setv packageIndex 0)
    (setv list_ (BasicArrayListD))
    (setv index 0)
    (setv size (nameSpaceWithPropertiesVector.size))
    (while (< index size)
      (setv nameSpaceWithProperties (nameSpaceWithPropertiesVector.get (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295)))))
      (list_.clear)
      (setv nameSpaceAndPropertiesVector (nameSpaceAndPropertiesTokenizer.getTokensFromString nameSpaceWithProperties list_))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
        (self.logUtil.putF (+ "\nPackageName and PackageName Properties Tokens: " (if (is-not (setx _js (str nameSpaceAndPropertiesVector)) None) _js "null")) self "NameSpaceRequestParam()"))
      (when (> (nameSpaceAndPropertiesVector.size) 0)
        (setv packageName (nameSpaceAndPropertiesVector.get 0))
        (when (is packageName None)
          (raise (Exception "Package Name Is Null")))
        (self.nameSpaceVector.add packageName)
        (when (> (nameSpaceAndPropertiesVector.size) 1)
          (setv properties (nameSpaceAndPropertiesVector.get 1))
          (setv packagePropertiesHashMap (self.generatePackagePropertiesHashMap properties))
          (self.nameSpacePropertiesHashMap.put (java_str packageIndex) packagePropertiesHashMap))
        (setv packageIndex (if (!= packageIndex 2147483647) (+ packageIndex 1) (- 2147483648)))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "NameSpace: " (if (is-not (setx _js (str self.nameSpaceVector)) None) _js "null")) self "NameSpaceRequestParam()"))
    None)
  (defn getPackages [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "NameSpace: " (if (is-not (setx _js (str self.nameSpaceVector)) None) _js "null")) self "getPackages()"))
    (return self.nameSpaceVector))
  (defn getPackageProperties [self #^ int packageIndex]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv packagePropertiesHashMap (self.nameSpacePropertiesHashMap.get (java_str packageIndex)))
    (when (is packagePropertiesHashMap None)
      (setv packagePropertiesHashMap (. (StdUtil.getInstance) (createHashMap))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "Package Properties: " (if (is-not (setx _js (str packagePropertiesHashMap)) None) _js "null")) self "getPackagesProperties()"))
    (return packagePropertiesHashMap))
  (defn getValue [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (self.logUtil.putF (+ "\nValue: " (if (is-not self.value None) self.value "null")) self "getValue()"))
    (return self.value))
  (defn generatePackagePropertiesHashMap [self #^ str properties]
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
        (setv propertyName (propertyNameValueVector.get (if (< index2 1073741823) (- (setx index2 (+ index2 1)) 1) (if (!= index2 2147483647) (- (setx index2 (+ index2 1)) 1) (+ (setx index2 (- 2147483648)) 4294967295)))))
        (if (> (propertyNameValueVector.size) 1)
          (do
            (setv propertyValue (propertyNameValueVector.get (if (< index2 1073741823) (- (setx index2 (+ index2 1)) 1) (if (!= index2 2147483647) (- (setx index2 (+ index2 1)) 1) (+ (setx index2 (- 2147483648)) 4294967295)))))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
              (self.logUtil.putF (+ "\nProperty Name: " (if (is-not propertyName None) propertyName "null") "\nProperty Value: " (if (is-not propertyValue None) propertyValue "null")) self "generatePackagePropertiesHashMap()"))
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

