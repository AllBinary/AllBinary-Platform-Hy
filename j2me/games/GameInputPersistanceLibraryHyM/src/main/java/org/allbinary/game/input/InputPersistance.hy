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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.game.configuration.persistance.BasicPersitance [BasicPersitance])
;GameInputPersistanceLibrary
(defclass [java_inherited_overloads] InputPersistance [BasicPersitance]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tsUtil" None))
    (. (vars self) (setdefault "hashtableUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.hashtableUtil (HashtableUtil.getInstance))
    None)
  (defn __init__ [self #^ str name]
    (__class__._java_defaults self)
    (. (super) (__init__ name))
    (__class__._init_fields self)
    None)
  (defn loadAll [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.game.input.GameKeyMappingFactory [GameKeyMappingFactory])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.DataInputStream [DataInputStream])
    (import javax.microedition.rms.RecordEnumeration [RecordEnumeration])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.game.configuration.persistance.NullRecordComparator [NullRecordComparator])
    (import org.allbinary.game.configuration.persistance.NullRecordFilter [NullRecordFilter])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
      (setv recordEnum (recordStore.enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR True))
      (setv gameActionInputId 0)
      (setv inputId 0)
      (setv gameActionInput None)
      (setv input None)
      (setv hashtable None)
      (setv gameKeyFactory (GameKeyMappingFactory.getInstance))
      (setv stringBuffer (StringMaker))
      (setv inputFactory (InputFactory.getInstance))
      (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (setv stdUtil (StdUtil.getInstance))
      (setv recordAsBytes None)
      (setv byteArrayInputStream None)
      (setv inputStream None)
      (while (java_predicate recordEnum "hasNextElement")
        (setv id (recordEnum.nextRecordId))
        (stringBuffer.delete 0 (stringBuffer.length))
        (self.logUtil.putF (str (. (stringBuffer.append self.persistanceStrings.LOADING_ID) (appendint id))) self self.persistanceStrings.LOAD_ALL)
        (setv recordAsBytes (self.tsUtil.getRecord recordStore id))
        (if (is-not recordAsBytes None)
          (do
            (setv byteArrayInputStream (ByteArrayInputStream recordAsBytes))
            (setv inputStream (DataInputStream byteArrayInputStream))
            (setv hashtable (stdUtil.createHashtable))
            (setv value 0)
            (while (> (inputStream.available) 0)
              (setv gameActionInputIdAsString (inputStream.readUTF))
              (setv value (java_parse_int gameActionInputIdAsString 10))
              (setv gameActionInputId value)
              (inputStream.readUTF)
              (setv value (java_parse_int (inputStream.readUTF) 10))
              (setv inputId value)
              (setv gameActionInput (gameKeyFactory.getGameKey (if (and (<= (setx _jw gameActionInputId) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
              (setv input (inputFactory.getInstanceById (if (and (<= (setx _jw inputId) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
              (if (or (is input inputFactory.NO_INPUT) (is gameActionInput None))
                (do
                  (stringBuffer.delete 0 (stringBuffer.length))
                  (when (is input inputFactory.NO_INPUT)
                    (stringBuffer.append self.persistanceStrings.ERROR_LOADING_ID)
                    (stringBuffer.appendlong inputId)
                    (stringBuffer.append self.persistanceStrings.GAME_ACTION_INPUT)
                    (stringBuffer.appendlong gameActionInputId)
                    (PreLogUtil.put (str stringBuffer) self self.persistanceStrings.LOAD_ALL))
                  (when (is gameActionInput None)
                    (stringBuffer.delete 0 (stringBuffer.length))
                    (stringBuffer.append self.persistanceStrings.ERROR_LOADING)
                    (stringBuffer.appendlong gameActionInputId)
                    (stringBuffer.append self.persistanceStrings.ID)
                    (stringBuffer.appendlong inputId)
                    (PreLogUtil.put (str stringBuffer) self self.persistanceStrings.LOAD_ALL)))
                None)
              (hashtable.put input gameActionInput))
            (self.valueList.add hashtable)
            (self.idList.add (smallIntegerSingletonFactory.getAt id)))
          None))
      (except [e Exception]
        (raise e))
      (finally
        (when (is-not recordStore None)
          (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.persistanceStrings.LOAD_ALL)
          (recordStore.closeRecordStore))))
    None)
  (defn save [self #^ AbeClientInformationInterface abeClientInformation #^ (get ABHashtable #(object object)) hashtable]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.DataOutputStream [DataOutputStream])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (setv stringBuffer (StringMaker))
      (PreLogUtil.put (str (. (stringBuffer.append self.persistanceStrings.SAVING) (append (. (StringUtil.getInstance) (toString hashtable))))) self self.commonStrings.SAVE)
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
      (setv byteArrayOutputStream (ByteArrayOutputStream))
      (setv outputStream (DataOutputStream byteArrayOutputStream))
      (setv gameActionInput None)
      (setv list_ None)
      (setv input None)
      (setv savedGameBytes None)
      (setv commonSeps (CommonSeps.getInstance))
      (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (setv inputObjectArray (self.hashtableUtil.getKeysAsArray hashtable))
      (setv size (len inputObjectArray))
      (for [index (range 0 size)]
        (setv gameActionInput (get inputObjectArray index))
        (setv list_ (hashtable.get (get inputObjectArray index)))
        (for [index2 (range 0 (list_.size))]
          (setv gameActionInputIdAsString (str (smallIntegerSingletonFactory.getAt (gameActionInput.getId))))
          (outputStream.writeUTF gameActionInputIdAsString)
          (outputStream.writeUTF commonSeps.EQUALS)
          (setv input (get list_.objectArray index2))
          (setv inputIdAsString (str (smallIntegerSingletonFactory.getAt (input.getId))))
          (outputStream.writeUTF inputIdAsString)))
      (setv savedGameBytes (byteArrayOutputStream.toByteArray))
      (recordStore.addRecord savedGameBytes 0 (len savedGameBytes))
      (except [e Exception]
        (raise e))
      (finally
        (when (is-not recordStore None)
          (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.commonStrings.SAVE)
          (recordStore.closeRecordStore))))
    None))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.DataInputStream import DataInputStream
; from java.io.DataOutputStream import DataOutputStream
; from javax.microedition.rms.RecordEnumeration import RecordEnumeration
; from javax.microedition.rms.RecordStore import RecordStore
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.game.configuration.persistance.NullRecordComparator import NullRecordComparator
; from org.allbinary.game.configuration.persistance.NullRecordFilter import NullRecordFilter
; from org.allbinary.game.configuration.persistance.NullRecordStore import NullRecordStore
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.HashtableUtil import HashtableUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable

