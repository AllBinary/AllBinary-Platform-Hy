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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameKeyEventHandler []
  (setv #^ GameKeyEventHandler instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.pressGameKeyEventHandler (PressGameKeyEventHandler.getInstance))
    (setv self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
    (setv self.downGameKeyEventHandler (DownGameKeyEventHandler.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameKeyEventHandler.instance))
  (defn removeAllListeners [self]
    (with [(java_monitor self.lockObject)]
      (self.pressGameKeyEventHandler.removeAllListeners)
      (self.upGameKeyEventHandler.removeAllListeners)
      (self.downGameKeyEventHandler.removeAllListeners))
    None)
  (defn addListenerForPlayer [self #^ EventListenerInterface eventListenerInterface #^ int playerInputId]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.logUtil.putF (str eventListenerInterface) self self.commonStrings.ADD_LISTENER)
    (self.pressGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    (. (self.upGameKeyEventHandler.getInstanceForPlayer playerInputId) (addListenerSingleThreaded eventListenerInterface))
    (. (self.downGameKeyEventHandler.getInstanceForPlayer playerInputId) (addListenerSingleThreaded eventListenerInterface))
    None)
  (defn addListener [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.logUtil.putF (str eventListenerInterface) self self.commonStrings.ADD_LISTENER)
    (self.pressGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    (self.upGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    (self.downGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    None)
  (defn removeListener [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.logUtil.putF (str eventListenerInterface) self self.commonStrings.REMOVE_LISTENER)
    (self.pressGameKeyEventHandler.removeListenerSingleThreaded eventListenerInterface)
    (self.upGameKeyEventHandler.removeListenerSingleThreaded eventListenerInterface)
    (self.downGameKeyEventHandler.removeListenerSingleThreaded eventListenerInterface)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
(import org.allbinary.game.input.event.PressGameKeyEventHandler [PressGameKeyEventHandler])
(import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
(import org.allbinary.game.input.event.DownGameKeyEventHandler [DownGameKeyEventHandler])
(defn _GameKeyEventHandler_instance []
  (return (GameKeyEventHandler)))

(lazy_static GameKeyEventHandler "instance" _GameKeyEventHandler_instance)

