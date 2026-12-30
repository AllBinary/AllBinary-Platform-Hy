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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass BasicPersitance []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.persistance.PlatformRecordIdUtil [PlatformRecordIdUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.persistanceStrings (PersistanceStrings.getInstance))
    (setv self.platformRecordIdUtil (PlatformRecordIdUtil.getInstance))
    (when (not-in "recordId" (vars self))
      (setv self.recordId None))
    (setv self.valueList (BasicArrayListD))
    (setv self.idList (BasicArrayListD))
    None)
  (defn __init__ [self #^ str recordId]
    (__class__._init_fields self)
    (setv self.recordId recordId)
    None)
  (defn deleteRecoreStore [self #^ AbeClientInformationInterface abeClientInformation]
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (RecordStore.deleteRecordStore (self.getRecordId abeClientInformation))
    None)
  (defn deleteAll [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv size (self.idList.size))
    (for [index (range 0 size)]
      (setv integer (get self.idList.objectArray index))
      (self.delete abeClientInformation (int integer)))
    (self.clear)
    None)
  (defn delete [self #^ AbeClientInformationInterface abeClientInformation #^ int deleteId]
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (self.logUtil.putF (str (. (StringMaker) (append self.persistanceStrings.DELETING_WITH_ID) (appendint deleteId))) self self.commonStrings.delete)
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
      (recordStore.deleteRecord deleteId)
      (except [e Exception]
        (raise e))
      (finally
        (when (is-not recordStore None)
          (PreLogUtil.put self.persistanceStrings.CLOSING_RECORDSTORE self self.commonStrings.delete)
          (recordStore.closeRecordStore))))
    None)
  (defn getRecordId [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (return (self.platformRecordIdUtil.getRecordId abeClientInformation self.recordId)))
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.valueList))
  (defn getIds [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.idList))
  (defn clear [self]
    (self.valueList.clear)
    (self.idList.clear)
    None))

; from javax.microedition.rms.RecordStore import RecordStore
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.persistance.PlatformRecordIdUtil import PlatformRecordIdUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.game.configuration.persistance.PersistanceStrings [PersistanceStrings])

