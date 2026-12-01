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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameKeyEventHandler []
  (setv #^ GameKeyEventHandler instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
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
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeAllListeners_unlocked") (__get__ self __class__)))))
    None)
  (defn _removeAllListeners_unlocked [self]
    (self.pressGameKeyEventHandler.removeAllListeners)
    (self.upGameKeyEventHandler.removeAllListeners)
    (self.downGameKeyEventHandler.removeAllListeners)
    None)
  (defn addListenerForPlayer [self eventListenerInterface playerInputId]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.logUtil.putF (str eventListenerInterface) self self.commonStrings.ADD_LISTENER)
    (self.pressGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    (. (self.upGameKeyEventHandler.getInstanceForPlayer playerInputId) (addListenerSingleThreaded eventListenerInterface))
    (. (self.downGameKeyEventHandler.getInstanceForPlayer playerInputId) (addListenerSingleThreaded eventListenerInterface))
    None)
  (defn addListener [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.logUtil.putF (str eventListenerInterface) self self.commonStrings.ADD_LISTENER)
    (self.pressGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    (self.upGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    (self.downGameKeyEventHandler.addListenerSingleThreaded eventListenerInterface)
    None)
  (defn removeListener [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.logUtil.putF (str eventListenerInterface) self self.commonStrings.REMOVE_LISTENER)
    (self.pressGameKeyEventHandler.removeListenerSingleThreaded eventListenerInterface)
    (self.upGameKeyEventHandler.removeListenerSingleThreaded eventListenerInterface)
    (self.downGameKeyEventHandler.removeListenerSingleThreaded eventListenerInterface)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.game.input.event.PressGameKeyEventHandler [PressGameKeyEventHandler])
(import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
(import org.allbinary.game.input.event.DownGameKeyEventHandler [DownGameKeyEventHandler])
(defn _GameKeyEventHandler_instance []
  (return (GameKeyEventHandler)))

(lazy_static GameKeyEventHandler "instance" _GameKeyEventHandler_instance)

