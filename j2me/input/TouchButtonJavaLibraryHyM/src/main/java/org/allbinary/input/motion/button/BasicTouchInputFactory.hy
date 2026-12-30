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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicTouchInputFactory []
  (setv #^ object instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "SPECIAL_BUTTON_SEVEN_TESTING_ONLY" (vars self))
      (setv self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY None))
    (when (not-in "SPECIAL_BUTTON_EIGHT_TESTING_ONLY" (vars self))
      (setv self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY None))
    (when (not-in "SPECIAL_BUTTON_SIX" (vars self))
      (setv self.SPECIAL_BUTTON_SIX None))
    (when (not-in "SPECIAL_BUTTON_FIVE" (vars self))
      (setv self.SPECIAL_BUTTON_FIVE None))
    (when (not-in "SPECIAL_BUTTON_FOUR" (vars self))
      (setv self.SPECIAL_BUTTON_FOUR None))
    (when (not-in "SPECIAL_BUTTON_THREE" (vars self))
      (setv self.SPECIAL_BUTTON_THREE None))
    (when (not-in "SPECIAL_BUTTON_TWO" (vars self))
      (setv self.SPECIAL_BUTTON_TWO None))
    (when (not-in "SPECIAL_BUTTON_ONE" (vars self))
      (setv self.SPECIAL_BUTTON_ONE None))
    (when (not-in "UP" (vars self))
      (setv self.UP None))
    (when (not-in "LEFT" (vars self))
      (setv self.LEFT None))
    (when (not-in "RIGHT" (vars self))
      (setv self.RIGHT None))
    (when (not-in "DOWN" (vars self))
      (setv self.DOWN None))
    (when (not-in "NONE" (vars self))
      (setv self.NONE None))
    (setv self.initialized False)
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is BasicTouchInputFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv BasicTouchInputFactory.instance (BasicTouchInputFactory)))
    (return BasicTouchInputFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (__class__._init_fields self)
    (setv MAX (. (InputFactory.getInstance) MAX))
    (setv self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY (TouchButtonInput (if (and (<= (setx _jw (- MAX 41)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 7 - Testing Only May Cross Over Key Values"))
    (setv self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY (TouchButtonInput (if (and (<= (setx _jw (- MAX 42)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 8 - Testing Only May Cross Over Key Values"))
    (setv self.SPECIAL_BUTTON_SIX (TouchButtonInput (if (and (<= (setx _jw (- MAX 30)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 6"))
    (setv self.SPECIAL_BUTTON_FIVE (TouchButtonInput (if (and (<= (setx _jw (- MAX 31)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 5"))
    (setv self.SPECIAL_BUTTON_FOUR (TouchButtonInput (if (and (<= (setx _jw (- MAX 32)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 4"))
    (setv self.SPECIAL_BUTTON_THREE (TouchButtonInput (if (and (<= (setx _jw (- MAX 33)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 3"))
    (setv self.SPECIAL_BUTTON_TWO (TouchButtonInput (if (and (<= (setx _jw (- MAX 34)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 2"))
    (setv self.SPECIAL_BUTTON_ONE (TouchButtonInput (if (and (<= (setx _jw (- MAX 35)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Button 1"))
    (setv self.UP (TouchButtonInput (if (and (<= (setx _jw (- MAX 36)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Up Button"))
    (setv self.LEFT (TouchButtonInput (if (and (<= (setx _jw (- MAX 37)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Left Button"))
    (setv self.RIGHT (TouchButtonInput (if (and (<= (setx _jw (- MAX 38)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Right Button"))
    (setv self.DOWN (TouchButtonInput (if (and (<= (setx _jw (- MAX 39)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Down Button"))
    (setv self.NONE (TouchButtonInput (if (and (<= (setx _jw (- MAX 40)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "No Button"))
    None)
  (defn init [self #^ InputToGameKeyMapping inputToGameKeyMapping]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (with [(java_monitor self.lockObject)]
      (when (not self.initialized)
        (setv self.initialized True)
        (self.list_.add self.UP)
        (self.list_.add self.LEFT)
        (self.list_.add self.RIGHT)
        (self.list_.add self.DOWN)
        (self.list_.add self.SPECIAL_BUTTON_TWO)
        (self.list_.add self.SPECIAL_BUTTON_FOUR)
        (self.list_.add self.SPECIAL_BUTTON_THREE)
        (self.list_.add self.SPECIAL_BUTTON_ONE)
        (self.list_.add self.SPECIAL_BUTTON_FIVE)
        (self.list_.add self.SPECIAL_BUTTON_SIX)
        (self.list_.add self.SPECIAL_BUTTON_SIX)
        (self.list_.add self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
        (self.list_.add self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
        (self.updateAllFromList self.list_ inputToGameKeyMapping)))
    None)
  (defn updateAll [self #^ InputToGameKeyMapping inputToGameKeyMapping]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (self.updateAllFromList self.list_ inputToGameKeyMapping)
    None)
  (defn updateAllFromList [self #^ BasicArrayList list_ #^ InputToGameKeyMapping inputToGameKeyMapping]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (appendint (list_.size)))) self "updateAll")
    (setv touchButtonInput None)
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv touchButtonInput (get list_.objectArray index))
      (touchButtonInput.update inputToGameKeyMapping))
    None)
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_)))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _BasicTouchInputFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static BasicTouchInputFactory "instance" _BasicTouchInputFactory_instance)

