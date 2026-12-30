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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass MultipartRequestParamForwardHelper []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    (when (not-in "requestMapInterface" (vars self))
      (setv self.requestMapInterface None))
    (when (not-in "page" (vars self))
      (setv self.page None))
    (when (not-in "command" (vars self))
      (setv self.command None))
    (when (not-in "paramVector" (vars self))
      (setv self.paramVector None))
    None)
  (defn __init__ [self #^ HelperTag parentHelperTag #^ str page #^ str command #^ BasicArrayList paramVector #^ PageContext pageContext]
    (import admin.taghelpers.InventoryItemViewParentTagHelper [InventoryItemViewParentTagHelper])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import tags.HelperTag [HelperTag])
    (__class__._init_fields self)
    (setv self.pageContext pageContext)
    (setv self.page page)
    (setv self.command command)
    (setv self.paramVector paramVector)
    (setv self.requestMapInterface (. (InventoryItemViewParentTagHelper.getInstance) (getRequestMapInterface parentHelperTag)))
    None)
  (defn forward [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (self.shouldForward)
        (setv params (self.getParams))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.page)
        (stringBuffer.append params)
        (self.pageContext.forward (str stringBuffer)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put commonStrings.EXCEPTION self "forward()" e))))
    None)
  (defn getParams [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv AMP commonSeps.AMPERSAND)
    (setv QUESTION commonSeps.QUESTION)
    (setv EQUALS commonSeps.EQUALS)
    (setv hashMap (self.requestMapInterface.getRequestHashMap))
    (setv stringBuffer (StringMaker))
    (setv size (self.paramVector.size))
    (for [index (range 0 size)]
      (setv key (self.paramVector.get index))
      (setv value (hashMap.get key))
      (if (!= index 0)
        (stringBuffer.append AMP)
        (stringBuffer.append QUESTION))
      (stringBuffer.append key)
      (stringBuffer.append EQUALS)
      (stringBuffer.append value))
    (return (str stringBuffer)))
  (defn shouldForward [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv hashMap (self.requestMapInterface.getRequestHashMap))
    (setv requestCommand (hashMap.get GLOBALS2.ADMINCOMMAND))
    (when (or (. (StringValidationUtil.getInstance) (isEmpty self.command)) (and (not (. (StringValidationUtil.getInstance) (isEmpty requestCommand))) (= (java_compare_to self.command requestCommand) 0)))
      (return True))
    (return False)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.http.request.RequestMapInterface import RequestMapInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from tags.HelperTag import HelperTag
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

