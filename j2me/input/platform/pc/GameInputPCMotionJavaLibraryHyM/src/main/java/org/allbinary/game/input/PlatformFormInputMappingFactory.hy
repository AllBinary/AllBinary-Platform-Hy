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
(defclass PlatformFormInputMappingFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.inputToGameKeyMapping (InputToGameKeyMapping.getNullInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is PlatformFormInputMappingFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv PlatformFormInputMappingFactory.instance (PlatformFormInputMappingFactory)))
    (return PlatformFormInputMappingFactory.instance))
  (defn getOrCreate [self]
    (import org.allbinary.game.input.PCKeyFactory [PCKeyFactory])
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (when (is self.inputToGameKeyMapping (InputToGameKeyMapping.getNullInstance))
        (setv pcKeyFactory (PCKeyFactory.getInstance))
        (setv inputToGameKeyMapping (InputToGameKeyMapping))
        (setv gameKeyFactory (GameKeyFactory.getInstance))
        (setv basicTouchInputFactory (BasicTouchInputFactory.getInstance))
        (inputToGameKeyMapping.add gameKeyFactory.UP pcKeyFactory.DPAD_UP)
        (inputToGameKeyMapping.add gameKeyFactory.DOWN pcKeyFactory.DPAD_DOWN)
        (inputToGameKeyMapping.add gameKeyFactory.LEFT pcKeyFactory.DPAD_LEFT)
        (inputToGameKeyMapping.add gameKeyFactory.RIGHT pcKeyFactory.DPAD_RIGHT)
        (inputToGameKeyMapping.add gameKeyFactory.KEY_NUM1 pcKeyFactory.ENTER)
        (inputToGameKeyMapping.add gameKeyFactory.UP basicTouchInputFactory.UP)
        (inputToGameKeyMapping.add gameKeyFactory.LEFT basicTouchInputFactory.LEFT)
        (inputToGameKeyMapping.add gameKeyFactory.RIGHT basicTouchInputFactory.RIGHT)
        (inputToGameKeyMapping.add gameKeyFactory.DOWN basicTouchInputFactory.DOWN)
        (setv self.inputToGameKeyMapping inputToGameKeyMapping))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
    (return self.inputToGameKeyMapping)))

; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.input.motion.button.BasicTouchInputFactory import BasicTouchInputFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PlatformFormInputMappingFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static PlatformFormInputMappingFactory "instance" _PlatformFormInputMappingFactory_instance)

