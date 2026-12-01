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
(import org.allbinary.logic.util.event.handler.BasicEventHandlerInterface [BasicEventHandlerInterface])
(defclass BasicEventHandler [BasicEventHandlerInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.eventStrings (EventStrings.getInstance))
    (when (not-in "eventListenerInterfaceList" (vars self))
      (setv self.eventListenerInterfaceList None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.eventListenerInterfaceList (BasicArrayListD))
    None)
  (defn removeAllListeners [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv self.eventListenerInterfaceList (BasicArrayListD))
    None)
  (defn addListeners [self vector]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv eventListenerInterface None)
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv eventListenerInterface (vector.get index))
      (self.addListenerInterface eventListenerInterface))
    None)
  (defn removeListeners [self vector]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv eventListenerInterface None)
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv eventListenerInterface (vector.get index))
      (self.removeListener eventListenerInterface))
    None)
  (defn addListenerSingleThreaded [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
      (self.eventListenerInterfaceList.add eventListenerInterface))
    None)
  (defn addListenerInterface [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
      (self.eventListenerInterfaceList.add eventListenerInterface))
    None)
  (defn removeListenerSingleThreaded [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.eventListenerInterfaceList.remove eventListenerInterface)
    None)
  (defn removeListener [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.eventListenerInterfaceList.remove eventListenerInterface)
    None)
  (defn fireEvent [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv eventListenerInterface None)
    (setv index 0)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (self.eventListenerInterfaceList.get index))
        (self.process eventObject eventListenerInterface)
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.eventStrings.FIRE_EVENT e)))
      (+= index 1))
    None)
  (defn process [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (eventListenerInterface.onEvent eventObject)
    None)
  (defn getEventListenerInterfaceListP [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.eventListenerInterfaceList))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.eventStrings.TOTAL_LISTENERS)
    (stringBuffer.appendint (self.eventListenerInterfaceList.size))
    (setv eventListenerInterface None)
    (setv index 0)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (self.eventListenerInterfaceList.get index))
        (stringBuffer.append self.eventStrings.LISTENER_LABEL)
        (stringBuffer.append (str eventListenerInterface))
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.TOSTRING e)))
      (+= index 1))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty

