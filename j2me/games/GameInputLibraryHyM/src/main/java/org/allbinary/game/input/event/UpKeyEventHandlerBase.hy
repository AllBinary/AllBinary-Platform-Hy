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
(import threading)
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] UpKeyEventHandlerBase [BasicEventHandler]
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
  (defn addListener [self playerGameInput]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (when (not (self.list_.contains playerGameInput))
      (self.list_.add playerGameInput))
    None)
  (defn removeAllListeners [self]
    (self.list_.clear)
    (java_super_call (super) "removeAllListeners")
    None)
  (defn removeListenerSingleThreaded [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.list_.remove eventListenerInterface)
    (java_super_call (super) "removeListenerSingleThreaded" eventListenerInterface)
    None)
  (defn removeListener [self eventListenerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeListener_unlocked") (__get__ self __class__)) eventListenerInterface)))
    None)
  (defn _removeListener_unlocked [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.list_.remove eventListenerInterface)
    (java_super_call (super) "removeListener" eventListenerInterface)
    None)
  (defn fireEventForInteger [self eventObject]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (setv index (self.list_.size))
    (while (>= (setx index (- index 1)) 0)
      (try
        (setv playerGameInput (get self.list_.objectArray index))
        (playerGameInput.onUpKeyEvent eventObject)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e))))
    (setv index 0)
    (setv eventListenerInterface None)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (self.eventListenerInterfaceList.get index))
        (self.processForInteger eventObject eventListenerInterface)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e)))
      (+= index 1))
    None)
  (defn processForInteger [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv upKeyEventListenerInterface eventListenerInterface)
    (upKeyEventListenerInterface.onUpKeyEvent eventObject)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append UpKeyEventHandlerBase.TOTAL_LISTENERS)
    (stringBuffer.appendint (self.list_.size))
    (for [index (range 0 (self.list_.size))]
      (try
        (setv eventListenerInterface (self.list_.get index))
        (stringBuffer.append UpKeyEventHandlerBase.LISTENER_LABEL)
        (stringBuffer.append (str eventListenerInterface))
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.TOSTRING e))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

