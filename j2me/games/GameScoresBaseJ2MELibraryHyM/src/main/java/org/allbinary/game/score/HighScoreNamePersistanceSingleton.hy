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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HighScoreNamePersistanceSingleton []
  (setv #^ HighScoreNamePersistanceSingleton SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.persistance.PlatformRecordIdUtil [PlatformRecordIdUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.platformRecordIdUtil (PlatformRecordIdUtil.getInstance))
    (setv self.RECORD_ID "_SN")
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.nameBasicArrayList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return HighScoreNamePersistanceSingleton.SINGLETON))
  (defn clear [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn deleteAll [self #^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv size (self.nameBasicArrayList.size))
    (for [index (range 0 size)]
      (setv integer (get self.nameBasicArrayList.objectArray index))
      (self.delete abeClientInformation gameInfo (int integer)))
    (self.clear)
    None)
  (defn getRecordId [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (return (self.platformRecordIdUtil.getRecordId abeClientInformation self.RECORD_ID)))
  (defn delete [self #^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo #^ int deleteId]
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (self.logUtil.putF (str (. (StringMaker) (append "Deleting: ") (appendint deleteId))) self self.commonStrings.delete)
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
      (recordStore.deleteRecord deleteId)
      (except [e Exception]
        (raise e))
      (finally
        (when (is-not recordStore None)
          (PreLogUtil.put "Closing RecordStore" self self.commonStrings.delete)
          (recordStore.closeRecordStore))))
    None)
  (defn getIds [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.nameBasicArrayList))
  (defn load [self #^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.DataInputStream [DataInputStream])
    (import javax.microedition.rms.RecordEnumeration [RecordEnumeration])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import javax.microedition.rms.RecordStoreException [RecordStoreException])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.configuration.persistance.NullRecordComparator [NullRecordComparator])
    (import org.allbinary.game.configuration.persistance.NullRecordFilter [NullRecordFilter])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.java.exception.ExceptionUtil [ExceptionUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (when (= self.name (. (StringUtil.getInstance) EMPTY_STRING))
        (setv LOADING_ID "Loading id: ")
        (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
        (setv recordEnum (recordStore.enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR True))
        (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
        (setv recordAsBytes None)
        (setv byteArrayInputStream None)
        (setv inputStream None)
        (while (java_predicate recordEnum "hasNextElement")
          (setv id (recordEnum.nextRecordId))
          (self.logUtil.putF (str (. (StringMaker) (append LOADING_ID) (appendint id))) self self.commonStrings.LOAD)
          (setv recordAsBytes (self.tsUtil.getRecord recordStore id))
          (setv byteArrayInputStream (ByteArrayInputStream recordAsBytes))
          (setv inputStream (DataInputStream byteArrayInputStream))
          (while (> (inputStream.available) 0)
            (setv self.name (inputStream.readUTF)))
          (self.nameBasicArrayList.add (smallIntegerSingletonFactory.getAt id))))
      (except [e Exception]
        (self.save abeClientInformation gameInfo self.name)
        (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.EXCEPTION_LABEL) (append (. (ExceptionUtil.getInstance) (getStackTrace e))))) self self.commonStrings.LOAD))
      (finally
        (try
          (when (is-not recordStore None)
            (PreLogUtil.put "Closing RecordStore" self self.commonStrings.LOAD)
            (recordStore.closeRecordStore))
          (except [e RecordStoreException]
            (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.LOAD e)))))
    (return self.name))
  (defn save [self #^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo #^ str name]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.DataOutputStream [DataOutputStream])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import javax.microedition.rms.RecordStoreException [RecordStoreException])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (self.logUtil.putF (str (. (StringMaker) (append "Saving: ") (append name))) self self.commonStrings.SAVE)
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
      (setv byteArrayOutputStream (ByteArrayOutputStream))
      (setv outputStream (DataOutputStream byteArrayOutputStream))
      (outputStream.writeUTF name)
      (setv savedGameBytes (byteArrayOutputStream.toByteArray))
      (recordStore.addRecord savedGameBytes 0 (len savedGameBytes))
      (setv self.name name)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.SAVE e))
      (finally
        (try
          (when (is-not recordStore None)
            (PreLogUtil.put "Closing RecordStore" self self.commonStrings.SAVE)
            (recordStore.closeRecordStore))
          (except [e RecordStoreException]
            (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.SAVE e)))))
    None))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.DataInputStream import DataInputStream
; from java.io.DataOutputStream import DataOutputStream
; from javax.microedition.rms.RecordEnumeration import RecordEnumeration
; from javax.microedition.rms.RecordStore import RecordStore
; from javax.microedition.rms.RecordStoreException import RecordStoreException
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.configuration.persistance.NullRecordComparator import NullRecordComparator
; from org.allbinary.game.configuration.persistance.NullRecordFilter import NullRecordFilter
; from org.allbinary.game.configuration.persistance.NullRecordStore import NullRecordStore
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.java.exception.ExceptionUtil import ExceptionUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.persistance.PlatformRecordIdUtil import PlatformRecordIdUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _HighScoreNamePersistanceSingleton_SINGLETON []
  (return (HighScoreNamePersistanceSingleton)))

(lazy_static HighScoreNamePersistanceSingleton "SINGLETON" _HighScoreNamePersistanceSingleton_SINGLETON)

