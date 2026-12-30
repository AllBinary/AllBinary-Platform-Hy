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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.event.DownGameKeyEventHandlerBase [DownGameKeyEventHandlerBase])
(defclass [java_inherited_overloads] DownGameKeyEventHandler [DownGameKeyEventHandlerBase]
  (setv #^ DownGameKeyEventHandler instance None)
  (setv #^ (get list DownGameKeyEventHandlerBase) instanceArray None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "playerInputIdFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.LocalPlayerInputIdFactory [LocalPlayerInputIdFactory])
    (setv self.playerInputIdFactory (LocalPlayerInputIdFactory.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return DownGameKeyEventHandler.instance))
  (defn getInstanceForDevice [self #^ int deviceId]
    (setv playerInputId (self.playerInputIdFactory.getPlayerForDevice deviceId))
    (return (get DownGameKeyEventHandler.instanceArray playerInputId)))
  (defn getInstanceForPlayer [self #^ int playerInputId]
    (return (get DownGameKeyEventHandler.instanceArray playerInputId)))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn removeAllListeners [self]
    (java_super_call (super) "removeAllListeners")
    (for [index (range (if (and (<= (setx _jw (- (len DownGameKeyEventHandler.instanceArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (. (get DownGameKeyEventHandler.instanceArray index) (removeAllListeners)))
    None)
  (defn removeListenerSingleThreaded [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (java_super_call (super) "removeListenerSingleThreaded" eventListenerInterface)
    (for [index (range (if (and (<= (setx _jw (- (len DownGameKeyEventHandler.instanceArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (. (get DownGameKeyEventHandler.instanceArray index) (removeListenerSingleThreaded eventListenerInterface)))
    None)
  (defn removeListener [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (with [(java_monitor self.lockObject)]
      (java_super_call (super) "removeListener" eventListenerInterface)
      (for [index (range (if (and (<= (setx _jw (- (len DownGameKeyEventHandler.instanceArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (. (get DownGameKeyEventHandler.instanceArray index) (removeListener eventListenerInterface))))
    None))

; from org.allbinary.game.input.LocalPlayerInputIdFactory import LocalPlayerInputIdFactory
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
(defn _DownGameKeyEventHandler_instance []
  (return (DownGameKeyEventHandler)))

(lazy_static DownGameKeyEventHandler "instance" _DownGameKeyEventHandler_instance)
(defn _DownGameKeyEventHandler_instanceArray []
  (import org.allbinary.game.input.event.DownGameKeyEventHandlerBase [DownGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownGameKeyEventHandlerBase [DownGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownGameKeyEventHandlerBase [DownGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownGameKeyEventHandlerBase [DownGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownGameKeyEventHandlerBase [DownGameKeyEventHandlerBase])
  (import org.allbinary.game.input.event.DownGameKeyEventHandlerBase [DownGameKeyEventHandlerBase])
  (return [(DownGameKeyEventHandlerBase) (DownGameKeyEventHandlerBase) (DownGameKeyEventHandlerBase) (DownGameKeyEventHandlerBase) (DownGameKeyEventHandlerBase) (DownGameKeyEventHandlerBase)]))

(lazy_static DownGameKeyEventHandler "instanceArray" _DownGameKeyEventHandler_instanceArray)

