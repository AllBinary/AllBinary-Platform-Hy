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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlatformInputMappingFactory []
  (setv #^ PlatformInputMappingFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.mapping.PersistentInputMapping [PersistentInputMapping])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.inputToGameKeyMapping (PersistentInputMapping.getNullInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PlatformInputMappingFactory.instance))
  (defn getPersistentInputMappingInstance [self]
    (import org.allbinary.game.input.MotionLaptopGameInputMapping [MotionLaptopGameInputMapping])
    (import org.allbinary.game.input.mapping.PersistentInputMapping [PersistentInputMapping])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (when (is self.inputToGameKeyMapping (PersistentInputMapping.getNullInstance))
        (setv self.inputToGameKeyMapping (MotionLaptopGameInputMapping)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
    (return self.inputToGameKeyMapping)))

; from org.allbinary.game.input.mapping.PersistentInputMapping import PersistentInputMapping
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PlatformInputMappingFactory_instance []
  (return (PlatformInputMappingFactory)))

(lazy_static PlatformInputMappingFactory "instance" _PlatformInputMappingFactory_instance)

