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
; package org.allbinary.game.configuration.persistance
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.configuration.persistance.BasicPersitance [BasicPersitance])
(defclass [java_inherited_overloads] KeyValuePersistance [BasicPersitance]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tsUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (setv self.tsUtil (TsUtil.getInstance))
    None)
  (defn __init__ [self #^ str recordId]
    (__class__._java_defaults self)
    (. (super) (__init__ recordId))
    (__class__._init_fields self)
    None)
  (defn loadAll [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.loadAllSize abeClientInformation 1)
    None)
  (defn loadAllSize [self #^ AbeClientInformationInterface abeClientInformation #^ int size]
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.game.configuration.persistance.NullRecordFilter [NullRecordFilter])
    (import org.allbinary.game.configuration.persistance.NullRecordComparator [NullRecordComparator])
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.DataInputStream [DataInputStream])
    (import javax.microedition.rms.RecordEnumeration [RecordEnumeration])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
      (setv recordEnum (recordStore.enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR True))
      (setv hashtable None)
      (setv name None)
      (setv value None)
      (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (setv stringBuffer (StringMaker))
      (setv recordAsBytes None)
      (setv byteArrayInputStream None)
      (setv inputStream None)
      (while (java_predicate recordEnum "hasNextElement")
        (setv id (recordEnum.nextRecordId))
        (stringBuffer.delete 0 (stringBuffer.length))
        (self.logUtil.putF (str (. (stringBuffer.append self.persistanceStrings.LOADING_ID) (appendint id))) self self.persistanceStrings.LOAD_ALL)
        (setv recordAsBytes (self.tsUtil.getRecord recordStore id))
        (when (is-not recordAsBytes None)
          (setv byteArrayInputStream (ByteArrayInputStream recordAsBytes))
          (setv inputStream (DataInputStream byteArrayInputStream))
          (setv hashtable (ABHashtable))
          (for [index (range 0 size)]
            (setv name (inputStream.readUTF))
            (inputStream.readUTF)
            (setv value (inputStream.readUTF))
            (hashtable.put name value))
          (self.valueList.add hashtable)
          (self.idList.add (smallIntegerSingletonFactory.getAt id))))
      (except [e Exception]
        (raise e))
      (finally
        (when (is-not recordStore None)
          (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.persistanceStrings.LOAD_ALL)
          (recordStore.closeRecordStore))))
    None)
  (defn save [self #^ AbeClientInformationInterface abeClientInformation #^ (get ABHashtable #(object object)) hashtable]
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.DataOutputStream [DataOutputStream])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (self.logUtil.putF (str (. (StringMaker) (append self.persistanceStrings.SAVING) (append (. (StringUtil.getInstance) (toString hashtable))))) self self.commonStrings.SAVE)
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
      (setv byteArrayOutputStream (ByteArrayOutputStream))
      (setv outputStream (DataOutputStream byteArrayOutputStream))
      (setv value None)
      (setv commonSeps (CommonSeps.getInstance))
      (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray hashtable)))
      (setv anyType None)
      (setv size (len objectArray))
      (for [index (range 0 size)]
        (outputStream.writeUTF (get objectArray index))
        (outputStream.writeUTF commonSeps.EQUALS)
        (setv anyType (get objectArray index))
        (setv value (hashtable.get anyType))
        (outputStream.writeUTF value))
      (setv tsUtil (TsUtil.getInstance))
      (setv savedGameBytes (tsUtil.getByteArray (str byteArrayOutputStream)))
      (recordStore.addRecord savedGameBytes 0 (len savedGameBytes))
      (except [e Exception]
        (raise e))
      (finally
        (when (is-not recordStore None)
          (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.commonStrings.SAVE)
          (recordStore.closeRecordStore))))
    None)
  (defn get [self #^ int index]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (get self.valueList.objectArray index))
    (return hashtable)))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.DataInputStream import DataInputStream
; from java.io.DataOutputStream import DataOutputStream
; from javax.microedition.rms.RecordEnumeration import RecordEnumeration
; from javax.microedition.rms.RecordStore import RecordStore
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.HashtableUtil import HashtableUtil

