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
; package org.allbinary.logic.util.event.handler
(import __future__ [annotations])
(import threading)
(import org.allbinary.logic.util.event.handler.BasicEventHandlerInterface [BasicEventHandlerInterface])
(defclass BasicEventHandler [BasicEventHandlerInterface]
  (setv #^ str PERFORMANCE_MESSAGE "Use Custom onEvent Methods for needed optimization")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "eventListenerInterfaceList" (vars self))
      (setv self.eventListenerInterfaceList None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.eventListenerInterfaceList (BasicArrayListD))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv stringBuffer (StringMaker))
    (setv LISTENER " Listener: ")
    (stringBuffer.append "Total Listeners: ")
    (stringBuffer.appendint (self.eventListenerInterfaceList.size))
    (setv eventListenerInterface None)
    (setv index 0)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (get self.eventListenerInterfaceList.objectArray index))
        (stringBuffer.append LISTENER)
        (stringBuffer.append (. (StringUtil.getInstance) (toString eventListenerInterface)))
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.TOSTRING e)))
      (+= index 1))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn removeAllListeners [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeAllListeners_unlocked") (__get__ self __class__)))))
    None)
  (defn _removeAllListeners_unlocked [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.eventListenerInterfaceList (BasicArrayListD))
    None)
  (defn addListenerSingleThreaded [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
      (self.eventListenerInterfaceList.add eventListenerInterface))
    None)
  (defn addListenerInterface [self eventListenerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addListenerInterface_unlocked") (__get__ self __class__)) eventListenerInterface)))
    None)
  (defn _addListenerInterface_unlocked [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
      (self.eventListenerInterfaceList.add eventListenerInterface))
    None)
  (defn removeListenerSingleThreaded [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.eventListenerInterfaceList.remove eventListenerInterface)
    None)
  (defn removeListener [self eventListenerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeListener_unlocked") (__get__ self __class__)) eventListenerInterface)))
    None)
  (defn _removeListener_unlocked [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.eventListenerInterfaceList.remove eventListenerInterface)
    None)
  (defn fireEvent [self eventObject]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_fireEvent_unlocked") (__get__ self __class__)) eventObject)))
    None)
  (defn _fireEvent_unlocked [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv index 0)
    (setv eventListenerInterface None)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (get self.eventListenerInterfaceList.objectArray index))
        (self.process eventObject eventListenerInterface)
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e)))
      (+= index 1))
    None)
  (defn process [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (eventListenerInterface.onEvent eventObject)
    None)
  (defn getEventListenerInterfaceListP [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.eventListenerInterfaceList)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

