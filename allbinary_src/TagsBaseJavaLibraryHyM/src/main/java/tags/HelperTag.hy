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
; package tags
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import tags.PropertiesTag [PropertiesTag])
(defclass [java_inherited_overloads] HelperTag [PropertiesTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tagHelperFactoryInterface" None))
    (. (vars self) (setdefault "anyType" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "tagHelperFactoryInterface" (vars self))
      (setv self.tagHelperFactoryInterface None))
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    None)
  (defn __init__ [self #^ TagHelperFactoryInterface tagHelperFactoryInterface]
    (__class__._java_defaults self)
    (import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR))
    (setv self.tagHelperFactoryInterface tagHelperFactoryInterface)
    None)
  (defn setHelper [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (is self.anyType None)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
        (self.logUtil.putF (+ "Creating TagHelper with: \n" (if (is-not (setx _js (str (self.getPropertiesHashMap))) None) _js "null")) self "doStartTag"))
      (setv self.anyType (self.tagHelperFactoryInterface.getInstance (self.getPropertiesHashMap) self.pageContext)))
    None)
  (defn getHelper [self]
    (return self.anyType))
  (defn doEndTag [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
      (self.logUtil.putF "Tag Ended" self "doEndTag"))
    (setv self.anyType None)
    (return (java_super_call (super) "doEndTag"))))

; from admin.taghelpers.TagHelperFactoryInterface import TagHelperFactoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

