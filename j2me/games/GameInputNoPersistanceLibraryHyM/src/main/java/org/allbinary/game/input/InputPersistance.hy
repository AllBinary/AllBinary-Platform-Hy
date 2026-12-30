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
(import org.allbinary.game.configuration.persistance.BasicPersitance [BasicPersitance])
;GameInputNoPersistanceLibrary
(defclass [java_inherited_overloads] InputPersistance [BasicPersitance]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "hashtableUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (setv self.hashtableUtil (HashtableUtil.getInstance))
    None)
  (defn __init__ [self #^ str name]
    (__class__._java_defaults self)
    (. (super) (__init__ name))
    (__class__._init_fields self)
    None)
  (defn loadAll [self #^ AbeClientInformationInterface abeClientInformation]
    (import javax.microedition.rms.RecordEnumeration [RecordEnumeration])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.game.configuration.persistance.NullRecordComparator [NullRecordComparator])
    (import org.allbinary.game.configuration.persistance.NullRecordFilter [NullRecordFilter])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
    (setv recordEnum (recordStore.enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR True))
    (setv hashtable None)
    (setv stringBuffer (StringMaker))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv id 0)
    (while (java_predicate recordEnum "hasNextElement")
      (setv id (recordEnum.nextRecordId))
      (stringBuffer.delete 0 (stringBuffer.length))
      (self.logUtil.putF (str (. (stringBuffer.append self.persistanceStrings.LOADING_ID) (appendint id))) self self.persistanceStrings.LOAD_ALL)
      (setv hashtable (. (StdUtil.getInstance) (createHashtable)))
      (self.valueList.add hashtable)
      (self.idList.add (smallIntegerSingletonFactory.getAt id)))
    (recordStore.closeRecordStore)
    None)
  (defn save [self #^ AbeClientInformationInterface abeClientInformation #^ (get ABHashtable #(object object)) hashtable]
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (PreLogUtil.put (str (. (StringMaker) (append self.persistanceStrings.NOT_SAVING) (append (. (StringUtil.getInstance) (toString hashtable))))) self self.commonStrings.SAVE)
    (setv recordStore (RecordStore.openRecordStore (self.getRecordId abeClientInformation) True))
    (setv gameActionInput None)
    (setv list_ None)
    (setv input None)
    (setv inputObjectArray (self.hashtableUtil.getKeysAsArray hashtable))
    (setv size (len inputObjectArray))
    (for [index (range 0 size)]
      (setv gameActionInput (get inputObjectArray index))
      (setv list_ (hashtable.get (get inputObjectArray index)))
      (for [index2 (range 0 (list_.size))]
        (setv input (list_.get index2))))
    (recordStore.closeRecordStore)
    None))

; from javax.microedition.rms.RecordEnumeration import RecordEnumeration
; from javax.microedition.rms.RecordStore import RecordStore
; from org.allbinary.game.configuration.persistance.NullRecordComparator import NullRecordComparator
; from org.allbinary.game.configuration.persistance.NullRecordFilter import NullRecordFilter
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.HashtableUtil import HashtableUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable

