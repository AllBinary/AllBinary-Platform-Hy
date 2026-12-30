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
; package org.allbinary.game.input.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] PressGameKeyEventHandler [BasicEventHandler]
  (setv #^ PressGameKeyEventHandler instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "list_" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return PressGameKeyEventHandler.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn addListener [self #^ PlayerGameInput playerGameInput]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (when (not (self.list_.contains playerGameInput))
      (self.list_.add playerGameInput))
    None)
  (defn removeAllListeners [self]
    (self.list_.clear)
    (java_super_call (super) "removeAllListeners")
    None)
  (defn removeListener [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.list_.remove eventListenerInterface)
    (java_super_call (super) "removeListener" eventListenerInterface)
    None)
  (defn fireEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv index (self.list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (try
        (setv playerGameInput (get self.list_.objectArray index))
        (playerGameInput.onPressGameKeyEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (java_super_call (super) "fireEvent" eventObject)
    None)
  (defn process [self #^ AllBinaryEventObject eventObject #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv pressGameKeyEventListenerInterface eventListenerInterface)
    (pressGameKeyEventListenerInterface.onPressGameKeyEvent eventObject)
    None))

; from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _PressGameKeyEventHandler_instance []
  (return (PressGameKeyEventHandler)))

(lazy_static PressGameKeyEventHandler "instance" _PressGameKeyEventHandler_instance)

