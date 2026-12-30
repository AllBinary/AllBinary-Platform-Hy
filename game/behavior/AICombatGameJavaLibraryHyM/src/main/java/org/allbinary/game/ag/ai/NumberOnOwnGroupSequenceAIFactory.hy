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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass NumberOnOwnGroupSequenceAIFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance [self #^ (get ABHashtable #(object object)) hashtable #^ (get list ArtificialIntelligenceInterface) artificialIntelligenceInterface #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (import org.allbinary.game.ag.ai.NumberInSameGroupSequence [NumberInSameGroupSequence])
    (import org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI [NumberOnOwnGroupSequenceAI])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv integerArray (. (NumberInSameGroupSequence.getInstance) NUMBER_ON_SAME_TEAM_SEQUENCE))
    (setv list_ (BasicArrayListD))
    (for [index (range 0 (len integerArray))]
      (setv integerCanBeNull (hashtable.get (get integerArray index)))
      (when (is integerCanBeNull None)
        (break))
      (list_.add integerCanBeNull))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Total AI Properties: ")
    (stringBuffer.appendint (list_.size))
    (stringBuffer.append " == Total AI: ")
    (stringBuffer.appendint (len artificialIntelligenceInterface))
    (stringBuffer.append " + 1")
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF (str stringBuffer) self commonStrings.GET_INSTANCE)
    (when (> (if (and (<= (setx _jw (- (len artificialIntelligenceInterface) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (list_.size))
      (raise (Exception "Not enough AI properties.")))
    (when (< (if (and (<= (setx _jw (- (len artificialIntelligenceInterface) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (list_.size))
      (raise (Exception "Too Many AI properties.")))
    (setv numberOnSameTeam (* [None] (list_.size)))
    (for [index (range 0 (len numberOnSameTeam))]
      (setv (get numberOnSameTeam index) (get list_.objectArray index)))
    (return (NumberOnOwnGroupSequenceAI numberOnSameTeam artificialIntelligenceInterface ownerLayerInterface gameInput))))

; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

