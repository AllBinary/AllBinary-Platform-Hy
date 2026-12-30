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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] DownKeyEventHandlerBase [BasicEventHandler]
  (setv #^ str TOTAL_LISTENERS " Total PlayerGameInput Listeners: ")
  (setv #^ str LISTENER_LABEL " PlayerGameInput Listener: ")
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "list_" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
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
  (defn removeListenerSingleThreaded [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.list_.remove eventListenerInterface)
    (java_super_call (super) "removeListenerSingleThreaded" eventListenerInterface)
    None)
  (defn removeListener [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (with [(java_monitor self.lockObject)]
      (self.list_.remove eventListenerInterface)
      (java_super_call (super) "removeListener" eventListenerInterface))
    None)
  (defn fireEventI [self #^ int eventObject]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv index (self.list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (try
        (setv playerGameInput (get self.list_.objectArray index))
        (playerGameInput.onDownKey eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (setv index 0)
    (setv eventListenerInterface None)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (self.eventListenerInterfaceList.get index))
        (self.processI eventObject eventListenerInterface)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e)))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    None)
  (defn fireEventForGameKeyEvent [self #^ GameKeyEvent eventObject]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv size (self.list_.size))
    (setv index size)
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (try
        (setv playerGameInput (get self.list_.objectArray index))
        (playerGameInput.onDownKeyEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (setv index 0)
    (setv eventListenerInterface None)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (self.eventListenerInterfaceList.get index))
        (self.processEvent eventObject eventListenerInterface)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e)))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    None)
  (defn processI [self #^ int eventObject #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv downKeyEventListenerInterface eventListenerInterface)
    (downKeyEventListenerInterface.onDownKey eventObject)
    None)
  (defn processEvent [self #^ GameKeyEvent eventObject #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv downKeyEventListenerInterface eventListenerInterface)
    (downKeyEventListenerInterface.onDownKeyEvent eventObject)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append DownKeyEventHandlerBase.TOTAL_LISTENERS)
    (stringBuffer.appendint (self.list_.size))
    (setv eventListenerInterface None)
    (setv index 0)
    (while (< index (self.list_.size))
      (try
        (setv eventListenerInterface (self.list_.get index))
        (stringBuffer.append DownKeyEventHandlerBase.LISTENER_LABEL)
        (stringBuffer.append (str eventListenerInterface))
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.TOSTRING e)))
      (+= index 1))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

