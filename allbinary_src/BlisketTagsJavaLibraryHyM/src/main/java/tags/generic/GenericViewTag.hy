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
; package tags.generic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.TransformTag [TransformTag])
(defclass [java_inherited_overloads] GenericViewTag [TransformTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "output" None))
    (. (vars self) (setdefault "file" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "output" (vars self))
      (setv self.output None))
    (when (not-in "file" (vars self))
      (setv self.file None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) JSPTAG))
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR))
    None)
  (defn setOutput [self #^ str value]
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (setv self.output value)
    (. (self.getPropertiesHashMap) (put (. (InputOutputTypeData.getInstance) NAME) self.output))
    None)
  (defn setFile [self #^ str value]
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (setv self.file value)
    (. (self.getPropertiesHashMap) (put (. (InputOutputTypeData.getInstance) FILE) self.file))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.InputOutputTypeData import InputOutputTypeData
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

