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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.score.HighScores [HighScores])
(defclass [java_inherited_overloads] RecordStoreHighScores [HighScores]
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ (get ABHashtable #(object object)) hashTable None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "platformRecordIdUtil" None))
    (. (vars self) (setdefault "tsUtil" None))
    (. (vars self) (setdefault "RECORD_ID" None))
    (. (vars self) (setdefault "MAXHIGHSCORES" 0))
    (. (vars self) (setdefault "gameInfo" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "recordComparatorInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.persistance.PlatformRecordIdUtil [PlatformRecordIdUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.platformRecordIdUtil (PlatformRecordIdUtil.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.RECORD_ID "_HS")
    (setv self.MAXHIGHSCORES 100)
    (when (not-in "gameInfo" (vars self))
      (setv self.gameInfo None))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (when (not-in "recordComparatorInterface" (vars self))
      (setv self.recordComparatorInterface None))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo #^ str name #^ str heading #^ str columnTwoHeading #^ RecordComparator recordComparatorInterface]
    (__class__._java_defaults self)
    (import javax.microedition.rms.RecordComparator [RecordComparator])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__ name heading columnTwoHeading))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (setv self.gameInfo gameInfo)
    (setv self.recordComparatorInterface recordComparatorInterface)
    (self.load)
    None)
  (defn [staticmethod] getInstance [#^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo #^ str highScoreName #^ str heading #^ str columnTwoHeading #^ RecordComparator recordComparatorInterface]
    (import javax.microedition.rms.RecordComparator [RecordComparator])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (with [(java_monitor RecordStoreHighScores.CLASS_LOCK_OBJECT)]
      (setv highScoresCanBeNull (RecordStoreHighScores.hashTable.get highScoreName))
      (when (is highScoresCanBeNull None)
        (setv highScores (RecordStoreHighScores abeClientInformation gameInfo highScoreName heading columnTwoHeading recordComparatorInterface))
        (RecordStoreHighScores.hashTable.put (highScores.getName) highScores)
        (return highScores))
      (return highScoresCanBeNull))
    None)
  (defn getRecordId [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (return (self.platformRecordIdUtil.getRecordId abeClientInformation (str (. (StringMaker) (append (. (CommonSeps.getInstance) UNDERSCORE)) (append (self.getName)) (append self.RECORD_ID))))))
  (defn addHighScore [self #^ HighScore newHighScore]
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import javax.microedition.rms.RecordStoreException [RecordStoreException])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (with [(java_monitor self.lockObject)]
      (setv recordStore NullRecordStore.NULL_RECORD_STORE)
      (try
        (self.logUtil.putF (str (. (StringMaker) (append "Adding HighScore: ") (appendlong (int (newHighScore.getScore))))) self self.commonStrings.ADD)
        (when (java_predicate self "isTooManyHighScores")
          (self.logUtil.putF "Removing Lowest Score" self self.commonStrings.ADD)
          (self.removeLowestHighScore))
        (setv recordStore (RecordStore.openRecordStore (self.getRecordId self.abeClientInformation) True))
        (setv highScoreBytes (newHighScore.getAsBytes))
        (setv recordId (recordStore.addRecord highScoreBytes 0 (len highScoreBytes)))
        (self.load)
        (except [e RecordStoreException]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD e))
        (except [e OSError]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD e))
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD e))
        (finally
          (try
            (when (is-not recordStore None)
              (PreLogUtil.put "Closing RecordStore" self self.commonStrings.ADD)
              (recordStore.closeRecordStore))
            (except [e RecordStoreException]
              (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD e))))))
    None)
  (defn removeLowestHighScore [self]
    (import org.allbinary.game.score.HighScore [HighScore])
    (import org.allbinary.game.score.HighScore [HighScore])
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.DataInputStream [DataInputStream])
    (import javax.microedition.rms.RecordComparator [RecordComparator])
    (import javax.microedition.rms.RecordEnumeration [RecordEnumeration])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import javax.microedition.rms.RecordStoreException [RecordStoreException])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.configuration.persistance.NullRecordComparator [NullRecordComparator])
    (import org.allbinary.game.configuration.persistance.NullRecordFilter [NullRecordFilter])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId self.abeClientInformation) True))
      (setv recordEnum (recordStore.enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR True))
      (setv scoreComparator self.recordComparatorInterface)
      (setv bestHighScore (HighScore (- 1) "none" GameInfo.NONE (scoreComparator.getBestScore)))
      (setv recordAsBytes None)
      (setv byteArrayInputStream None)
      (setv inputStream None)
      (while (java_predicate recordEnum "hasNextElement")
        (setv id (recordEnum.nextRecordId))
        (setv recordAsBytes (self.tsUtil.getRecord recordStore id))
        (when (is-not recordAsBytes None)
          (setv byteArrayInputStream (ByteArrayInputStream recordAsBytes))
          (setv inputStream (DataInputStream byteArrayInputStream))
          (setv name (inputStream.readUTF))
          (setv nextScore (inputStream.readLong))
          (setv nextCurrentHighScore (HighScore id name GameInfo.NONE nextScore))
          (when (= (self.recordComparatorInterface.compare (nextCurrentHighScore.getAsBytes) (bestHighScore.getAsBytes)) RecordComparator.FOLLOWS)
            (setv bestHighScore nextCurrentHighScore))))
      (when (!= (bestHighScore.getId) (- 1))
        (self.logUtil.putF (str (. (StringMaker) (append "Removing Lowest HighScore: ") (appendlong (int (bestHighScore.getScore))))) self self.commonStrings.LOAD)
        (recordStore.deleteRecord (bestHighScore.getId)))
      (except [e RecordStoreException]
        (self.logUtil.put self.commonStrings.EXCEPTION self "removeLowestHighScore" e))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "removeLowestHighScore" e))
      (finally
        (try
          (when (is-not recordStore None)
            (PreLogUtil.put "Closing RecordStore" self "removeLowestHighScore")
            (recordStore.closeRecordStore))
          (except [e RecordStoreException]
            (self.logUtil.put self.commonStrings.EXCEPTION self "removeLowestHighScore" e)))))
    None)
  (defn load [self]
    (import org.allbinary.game.score.HighScore [HighScore])
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.DataInputStream [DataInputStream])
    (import javax.microedition.rms.RecordComparator [RecordComparator])
    (import javax.microedition.rms.RecordEnumeration [RecordEnumeration])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import javax.microedition.rms.RecordStoreException [RecordStoreException])
    (import javax.microedition.rms.RecordStoreNotFoundException [RecordStoreNotFoundException])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.configuration.persistance.NullRecordComparator [NullRecordComparator])
    (import org.allbinary.game.configuration.persistance.NullRecordFilter [NullRecordFilter])
    (import org.allbinary.game.configuration.persistance.NullRecordStore [NullRecordStore])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv recordStore NullRecordStore.NULL_RECORD_STORE)
    (try
      (setv recordStore (RecordStore.openRecordStore (self.getRecordId self.abeClientInformation) True))
      (self.setList (BasicArrayListD))
      (setv recordEnum (recordStore.enumerateRecords NullRecordFilter.NULL_RECORD_FILTER NullRecordComparator.NULL_RECORD_COMPARATOR True))
      (setv recordAsBytes None)
      (setv byteArrayInputStream None)
      (setv inputStream None)
      (while (java_predicate recordEnum "hasNextElement")
        (setv id (recordEnum.nextRecordId))
        (setv recordAsBytes (self.tsUtil.getRecord recordStore id))
        (when (is-not recordAsBytes None)
          (setv byteArrayInputStream (ByteArrayInputStream recordAsBytes))
          (setv inputStream (DataInputStream byteArrayInputStream))
          (try
            (setv name (inputStream.readUTF))
            (setv score (inputStream.readLong))
            (setv newHighScore (HighScore id name GameInfo.NONE score))
            (setv list_ (self.getList))
            (setv size (list_.size))
            (setv lastIndex size)
            (for [index (range 0 size)]
              (setv highScore (get list_.objectArray index))
              (when (= (self.recordComparatorInterface.compare (newHighScore.getAsBytes) (highScore.getAsBytes)) RecordComparator.PRECEDES)
                (setv lastIndex index)
                (break)))
            (list_.addAt lastIndex newHighScore)
            (except [e EOFException]
              (self.logUtil.put "EOF" self self.commonStrings.LOAD e)
              (raise e)))))
      (except [e RecordStoreNotFoundException]
        (self.logUtil.put "No High Scores" self self.commonStrings.LOAD e))
      (except [e RecordStoreException]
        (self.logUtil.put self.commonStrings.UNKNOWN self self.commonStrings.LOAD e))
      (except [e OSError]
        (self.logUtil.put self.commonStrings.UNKNOWN self self.commonStrings.LOAD e))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.UNKNOWN self self.commonStrings.LOAD e))
      (finally
        (try
          (when (is-not recordStore None)
            (PreLogUtil.put "Closing RecordStore" self self.commonStrings.LOAD)
            (recordStore.closeRecordStore))
          (except [e RecordStoreException]
            (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.LOAD e)))))
    None)
  (defn isTooManyHighScores [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (and (is-not (self.getList) None) (< (. (self.getList) (size)) self.MAXHIGHSCORES))
      (return False)
      (do
        (self.logUtil.putF (str (. (StringMaker) (append "HighScores RecordStore Max Reached: ") (appendint self.MAXHIGHSCORES))) self "isTooManyHighScores")
        (return True)))
    None)
  (defn isBestScore [self #^ HighScore newHighScore]
    (import javax.microedition.rms.RecordComparator [RecordComparator])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (try
        (if (not (java_predicate self "isTooManyHighScores"))
          (do
            (self.logUtil.putF "Slot Available for a High Score" self "isBestScore")
            (return True))
          (do
            (setv list_ (self.getList))
            (setv size (list_.size))
            (for [index (range 0 size)]
              (setv highScore (get list_.objectArray index))
              (when (= (self.recordComparatorInterface.compare (newHighScore.getAsBytes) (highScore.getAsBytes)) RecordComparator.FOLLOWS)
                (self.logUtil.putF "Obtained a High Score" self "isBestScore")
                (return True)))))
        (self.logUtil.putF "Not a High Score" self "isBestScore")
        (return False)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)
          (raise e))))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (setv list_ (self.getList))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv highScore (get list_.objectArray index))
      (stringBuffer.append (highScore.getScoreString))
      (stringBuffer.append (. (CommonSeps.getInstance) COMMA_SEP)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.DataInputStream import DataInputStream
; from java.io.EOFException import EOFException
; from java.io.IOException import IOException
; from javax.microedition.rms.RecordComparator import RecordComparator
; from javax.microedition.rms.RecordEnumeration import RecordEnumeration
; from javax.microedition.rms.RecordStore import RecordStore
; from javax.microedition.rms.RecordStoreException import RecordStoreException
; from javax.microedition.rms.RecordStoreNotFoundException import RecordStoreNotFoundException
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.configuration.persistance.NullRecordComparator import NullRecordComparator
; from org.allbinary.game.configuration.persistance.NullRecordFilter import NullRecordFilter
; from org.allbinary.game.configuration.persistance.NullRecordStore import NullRecordStore
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.persistance.PlatformRecordIdUtil import PlatformRecordIdUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _RecordStoreHighScores_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static RecordStoreHighScores "CLASS_LOCK_OBJECT" _RecordStoreHighScores_CLASS_LOCK_OBJECT)
(defn _RecordStoreHighScores_hashTable []
  (import org.allbinary.logic.StdUtil [StdUtil])
  (import org.allbinary.util.ABHashtable [ABHashtable])
  (return (. (StdUtil.getInstance) (createHashtable))))

(lazy_static RecordStoreHighScores "hashTable" _RecordStoreHighScores_hashTable)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.EOFException [EOFException])

