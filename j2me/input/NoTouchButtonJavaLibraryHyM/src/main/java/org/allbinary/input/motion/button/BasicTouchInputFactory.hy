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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicTouchInputFactory []
  (setv #^ object instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.SPECIAL_BUTTON_SIX (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 30) "Button 6"))
    (setv self.SPECIAL_BUTTON_FIVE (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 31) "Button 5"))
    (setv self.SPECIAL_BUTTON_FOUR (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 32) "Button 4"))
    (setv self.SPECIAL_BUTTON_THREE (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 33) "Button 3"))
    (setv self.SPECIAL_BUTTON_TWO (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 34) "Button 2"))
    (setv self.SPECIAL_BUTTON_ONE (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 35) "Button 1"))
    (setv self.UP (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 36) "Up Button"))
    (setv self.LEFT (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 37) "Left Button"))
    (setv self.RIGHT (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 38) "Right Button"))
    (setv self.DOWN (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 39) "Down Button"))
    (setv self.NONE (TouchButtonInput (- (. (InputFactory.getInstance) MAX) 40) "No Button"))
    (setv self.initialized False)
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= BasicTouchInputFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv BasicTouchInputFactory.instance (BasicTouchInputFactory)))
    (return BasicTouchInputFactory.instance))
  (defn init [self inputToGameKeyMapping]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_init_unlocked") (__get__ self __class__)) inputToGameKeyMapping)))
    None)
  (defn _init_unlocked [self inputToGameKeyMapping]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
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
      (self.updateAllList self.list_ inputToGameKeyMapping))
    None)
  (defn updateAll [self inputToGameKeyMapping]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (self.updateAllList (self.getList) inputToGameKeyMapping)
    None)
  (defn updateAllList [self list_ inputToGameKeyMapping]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START)) (appendint (list_.size)))) self "updateAll")
    (for [index (range (- (list_.size) 1) (- 0 1) (- 1))]
      (setv touchButtonInput (list_.get index))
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
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.input.motion.button.TouchButtonInput [TouchButtonInput])
(defn _BasicTouchInputFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static BasicTouchInputFactory "instance" _BasicTouchInputFactory_instance)

