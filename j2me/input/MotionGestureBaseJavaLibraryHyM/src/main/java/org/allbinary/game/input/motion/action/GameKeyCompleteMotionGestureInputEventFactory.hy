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
; package org.allbinary.game.input.motion.action
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameKeyCompleteMotionGestureInputEventFactory []
  (setv #^ GameKeyCompleteMotionGestureInputEventFactory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.eventList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameKeyCompleteMotionGestureInputEventFactory.SINGLETON))
  (defn add [self #^ GameKeyCompleteMotionGestureInputEvent gameKeyCompleteMotionGestureInputEvent]
    (self.eventList.add gameKeyCompleteMotionGestureInputEvent)
    None)
  (defn updateAll [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (appendint (self.eventList.size)))) self "updateAll")
    (for [index (range (if (and (<= (setx _jw (- (self.eventList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv gameKeyCompleteMotionGestureInputEvent (get self.eventList.objectArray index))
      (gameKeyCompleteMotionGestureInputEvent.update))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _GameKeyCompleteMotionGestureInputEventFactory_SINGLETON []
  (return (GameKeyCompleteMotionGestureInputEventFactory)))

(lazy_static GameKeyCompleteMotionGestureInputEventFactory "SINGLETON" _GameKeyCompleteMotionGestureInputEventFactory_SINGLETON)

