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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.event.DownKeyEventHandlerBase [DownKeyEventHandlerBase])
(defclass [java_inherited_overloads] DownKeyEventHandler [DownKeyEventHandlerBase]
  (setv #^ DownKeyEventHandler instance None)
  (setv #^ (get list DownKeyEventHandlerBase) instanceArray None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "playerInputIdFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.LocalPlayerInputIdFactory [LocalPlayerInputIdFactory])
    (setv self.playerInputIdFactory (LocalPlayerInputIdFactory.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return DownKeyEventHandler.instance))
  (defn getInstanceForDevice [self deviceId]
    (setv playerInputId (self.playerInputIdFactory.getPlayerForDevice deviceId))
    (return (get DownKeyEventHandler.instanceArray playerInputId)))
  (defn getInstanceForPlayer [self playerInputId]
    (return (get DownKeyEventHandler.instanceArray playerInputId)))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn removeAllListeners [self]
    (java_super_call (super) "removeAllListeners")
    (for [index (range (- (len DownKeyEventHandler.instanceArray) 1) (- 0 1) (- 1))]
      (. (get DownKeyEventHandler.instanceArray index) (removeAllListeners)))
    None)
  (defn removeListenerSingleThreaded [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (java_super_call (super) "removeListenerSingleThreaded" eventListenerInterface)
    (for [index (range (- (len DownKeyEventHandler.instanceArray) 1) (- 0 1) (- 1))]
      (. (get DownKeyEventHandler.instanceArray index) (removeListenerSingleThreaded eventListenerInterface)))
    None)
  (defn removeListener [self eventListenerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeListener_unlocked") (__get__ self __class__)) eventListenerInterface)))
    None)
  (defn _removeListener_unlocked [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (java_super_call (super) "removeListener" eventListenerInterface)
    (for [index (range (- (len DownKeyEventHandler.instanceArray) 1) (- 0 1) (- 1))]
      (. (get DownKeyEventHandler.instanceArray index) (removeListener eventListenerInterface)))
    None))

; from org.allbinary.game.input.LocalPlayerInputIdFactory import LocalPlayerInputIdFactory
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
(defn _DownKeyEventHandler_instance []
  (return (DownKeyEventHandler)))

(lazy_static DownKeyEventHandler "instance" _DownKeyEventHandler_instance)
(defn _DownKeyEventHandler_instanceArray []
  (import org.allbinary.game.input.event.DownKeyEventHandlerBase [DownKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownKeyEventHandlerBase [DownKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownKeyEventHandlerBase [DownKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownKeyEventHandlerBase [DownKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownKeyEventHandlerBase [DownKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownKeyEventHandlerBase [DownKeyEventHandlerBase])
  (return [(DownKeyEventHandlerBase) (DownKeyEventHandlerBase) (DownKeyEventHandlerBase) (DownKeyEventHandlerBase) (DownKeyEventHandlerBase) (DownKeyEventHandlerBase)]))

(lazy_static DownKeyEventHandler "instanceArray" _DownKeyEventHandler_instanceArray)

