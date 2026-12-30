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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import javax.microedition.rms.RecordComparator [RecordComparator])
(defclass ScoreComparator [RecordComparator]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "isHighestBest" (vars self))
      (setv self.isHighestBest False))
    None)
  (defn __init__ [self #^ bool isHighestBest]
    (__class__._init_fields self)
    (setv self.isHighestBest isHighestBest)
    None)
  (defn getBestScore [self]
    (return (if self.isHighestBest 9223372036854775807 0)))
  (defn compare [self #^ (get list int) recordOne #^ (get list int) recordTwo]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.DataInputStream [DataInputStream])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv byteArrayInputStreamOne (ByteArrayInputStream recordOne))
    (setv inputStreamOne (DataInputStream byteArrayInputStreamOne))
    (setv byteArrayInputStreamTwo (ByteArrayInputStream recordTwo))
    (setv inputStreamTwo (DataInputStream byteArrayInputStreamTwo))
    (setv scoreOne 0)
    (setv scoreTwo 0)
    (try
      (inputStreamOne.readUTF)
      (inputStreamTwo.readUTF)
      (setv scoreOne (inputStreamOne.readLong))
      (setv scoreTwo (inputStreamTwo.readLong))
      (except [e EOFException]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "compare" e))
      (except [e OSError]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "compare" e))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "compare" e)))
    (if self.isHighestBest
      (return (self.getHighTooLow scoreOne scoreTwo))
      (return (self.getLowTooHigh scoreOne scoreTwo)))
    None)
  (defn getHighTooLow [self #^ long scoreOne #^ long scoreTwo]
    (cond
      (> scoreOne scoreTwo)
        (return RecordComparator.PRECEDES)
      (< scoreOne scoreTwo)
        (return RecordComparator.FOLLOWS)
      True
        (return RecordComparator.EQUIVALENT))
    None)
  (defn getLowTooHigh [self #^ long scoreOne #^ long scoreTwo]
    (cond
      (< scoreOne scoreTwo)
        (return RecordComparator.PRECEDES)
      (> scoreOne scoreTwo)
        (return RecordComparator.FOLLOWS)
      True
        (return RecordComparator.EQUIVALENT))
    None))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.DataInputStream import DataInputStream
; from java.io.EOFException import EOFException
; from java.io.IOException import IOException
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.EOFException [EOFException])

