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
; package org.allbinary.game.input.mapping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
;GameInputNoPersistanceLibrary
(defclass PersistentInputMapping []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.mapping.event.InputMappingEvent [InputMappingEvent])
    (import org.allbinary.game.input.mapping.event.NullInputMappingEventListener [NullInputMappingEventListener])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.EnumerationUtil [EnumerationUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    (setv self.inputMapping (InputToGameKeyMapping))
    (setv self.inputMappingEventListenerInterface NullInputMappingEventListener.NULL_INPUT_MAPPING_EVENT_LISTENER)
    (when (not-in "inputPersistance" (vars self))
      (setv self.inputPersistance None))
    (setv self.inputMappingEvent (InputMappingEvent self))
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.game.configuration.persistance.GamePersistanceStrings [GamePersistanceStrings])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is PersistentInputMapping.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv PersistentInputMapping.instance (PersistentInputMapping (. (GamePersistanceStrings.getInstance) SAVED_INPUT_CONFIGURATION_RECORD_ID))))
    (return PersistentInputMapping.instance))
  (defn __init__ [self #^ str name]
    (import org.allbinary.game.input.InputPersistance [InputPersistance])
    (__class__._init_fields self)
    (setv self.inputPersistance (InputPersistance name))
    None)
  (defn getTotalMapped [self]
    (return (. (self.getInputMapping) (getHashtable) (size))))
  (defn isDefaultNew [self]
    (return False))
  (defn getDefault [self]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (return (InputToGameKeyMapping.getNullInstance)))
  (defn setDefault [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (self.getInputMapping) (removeAll))
    (. (self.getInputMapping) (addMapping (self.getDefault)))
    (self.save abeClientInformation)
    None)
  (defn update [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.inputPersistance.deleteAll abeClientInformation)
    (self.save abeClientInformation)
    None)
  (defn save [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.inputPersistance.save abeClientInformation (. (self.getInputMapping) (getHashtable)))
    (self.inputMappingEvent.setInputToGameKeyMapping (self.getInputMapping))
    (when (is-not (self.getInputMappingEventListenerInterface) None)
      (. (self.getInputMappingEventListenerInterface) (onInputMappingEvent self.inputMappingEvent)))
    None)
  (defn init [self #^ AbeClientInformationInterface abeClientInformation]
    (import java.util.Enumeration [Enumeration])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.INIT)
    (try
      (self.inputPersistance.loadAll abeClientInformation)
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.INIT e)
        (self.inputPersistance.deleteRecoreStore abeClientInformation)
        (self.setDefault abeClientInformation)
        (self.inputPersistance.loadAll abeClientInformation)))
    (setv list_ (self.inputPersistance.getList))
    (setv totalMappedTo 0)
    (setv size (list_.size))
    (setv hashtable None)
    (setv enumeration None)
    (setv mappedToInput None)
    (setv gameActionInput None)
    (for [index (range 0 size)]
      (setv hashtable (get list_.objectArray index))
      (setv enumeration (hashtable.keys))
      (while (self.enumerationUtil.hasMoreElements enumeration)
        (setv mappedToInput (self.enumerationUtil.nextElement enumeration))
        (setv gameActionInput (hashtable.get mappedToInput))
        (setv totalMappedTo (if (!= totalMappedTo 2147483647) (+ totalMappedTo 1) (- 2147483648)))
        (. (self.getInputMapping) (add gameActionInput mappedToInput))))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "End - Total Loaded Keys Mapped: ")
    (stringBuffer.appendint (self.getTotalMapped))
    (stringBuffer.append " to: ")
    (stringBuffer.appendint totalMappedTo)
    (self.logUtil.putF (str stringBuffer) self self.commonStrings.INIT)
    None)
  (defn setInputMappingEventListenerInterface [self #^ InputMappingEventListenerInterface inputMappingEventListenerInterface]
    (import org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface [InputMappingEventListenerInterface])
    (setv self.inputMappingEventListenerInterface inputMappingEventListenerInterface)
    None)
  (defn getInputMappingEventListenerInterface [self]
    (import org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface [InputMappingEventListenerInterface])
    (return self.inputMappingEventListenerInterface))
  (defn getInputMapping [self]
    (return self.inputMapping))
  (defn isDelete [self #^ Input input]
    (import org.allbinary.game.input.Input [Input])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn isSystemInput [self #^ Input input]
    (import org.allbinary.game.input.Input [Input])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED))))

; from java.util.Enumeration import Enumeration
; from org.allbinary.game.configuration.persistance.GamePersistanceStrings import GamePersistanceStrings
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.InputPersistance import InputPersistance
; from org.allbinary.game.input.mapping.event.InputMappingEvent import InputMappingEvent
; from org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface import InputMappingEventListenerInterface
; from org.allbinary.game.input.mapping.event.NullInputMappingEventListener import NullInputMappingEventListener
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.EnumerationUtil import EnumerationUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
(defn _PersistentInputMapping_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static PersistentInputMapping "instance" _PersistentInputMapping_instance)

