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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import org.allbinary.logic.util.event.handler.BasicEventHandlerInterface [BasicEventHandlerInterface])
(defclass BasicEventHandler [BasicEventHandlerInterface]
  (setv #^ str PERFORMANCE_MESSAGE "Use Custom onEvent Methods for needed optimization")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.lockObject (object))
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
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn removeAllListeners [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (with [(java_monitor self.lockObject)]
      (setv self.eventListenerInterfaceList (BasicArrayListD)))
    None)
  (defn addListenerSingleThreaded [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
      (self.eventListenerInterfaceList.add eventListenerInterface))
    None)
  (defn addListenerInterface [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (with [(java_monitor self.lockObject)]
      (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
        (self.eventListenerInterfaceList.add eventListenerInterface)))
    None)
  (defn removeListenerSingleThreaded [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (self.eventListenerInterfaceList.remove eventListenerInterface)
    None)
  (defn removeListener [self #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (with [(java_monitor self.lockObject)]
      (self.eventListenerInterfaceList.remove eventListenerInterface))
    None)
  (defn fireEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (with [(java_monitor self.lockObject)]
      (setv index 0)
      (setv eventListenerInterface None)
      (while (< index (self.eventListenerInterfaceList.size))
        (try
          (setv eventListenerInterface (get self.eventListenerInterfaceList.objectArray index))
          (self.process eventObject eventListenerInterface)
          (except [e Exception]
            (setv commonStrings (CommonStrings.getInstance))
            (self.logUtil.put commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e)))
        (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648)))))
    None)
  (defn process [self #^ AllBinaryEventObject eventObject #^ EventListenerInterface eventListenerInterface]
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

