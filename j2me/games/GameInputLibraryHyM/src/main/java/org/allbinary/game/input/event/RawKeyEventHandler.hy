; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RawKeyEventHandler []
  (setv #^ RawKeyEventHandler instance None)
  (setv #^ str TOTAL_LISTENERS "Total Listeners: ")
  (setv #^ str LISTENER_LABEL " Listener: ")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "eventListenerInterfaceList" (vars self))
      (setv self.eventListenerInterfaceList None))
    None)
  (defn [staticmethod] getInstance []
    (return RawKeyEventHandler.instance))
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.eventListenerInterfaceList (BasicArrayListD))
    None)
  (defn removeAllListeners [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.eventListenerInterfaceList (BasicArrayListD))
    None)
  (defn addListeners [self #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv eventListenerInterface None)
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv eventListenerInterface (vector.get index))
      (self.addListener eventListenerInterface))
    None)
  (defn addListenerSingleThreaded [self #^ RawKeyEventListener eventListenerInterface]
    (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
      (self.eventListenerInterfaceList.add eventListenerInterface))
    None)
  (defn addListener [self #^ RawKeyEventListener eventListenerInterface]
    (when (not (self.eventListenerInterfaceList.contains eventListenerInterface))
      (self.eventListenerInterfaceList.add eventListenerInterface))
    None)
  (defn removeListenerSingleThreaded [self #^ RawKeyEventListener eventListenerInterface]
    (self.eventListenerInterfaceList.remove eventListenerInterface)
    None)
  (defn removeListener [self #^ RawKeyEventListener eventListenerInterface]
    (self.eventListenerInterfaceList.remove eventListenerInterface)
    None)
  (defn fireEvent [self #^ int keyCode #^ int deviceId #^ bool repeated]
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv eventListenerInterface None)
    (setv index 0)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (self.eventListenerInterfaceList.get index))
        (self.process keyCode deviceId repeated eventListenerInterface)
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self (. (EventStrings.getInstance) FIRE_EVENT) e)))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    None)
  (defn process [self #^ int keyCode #^ int deviceId #^ bool repeated #^ RawKeyEventListener eventListenerInterface]
    (eventListenerInterface.onEventRaw keyCode deviceId repeated)
    None)
  (defn getEventListenerInterfaceListP [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.eventListenerInterfaceList))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append RawKeyEventHandler.TOTAL_LISTENERS)
    (stringBuffer.appendint (self.eventListenerInterfaceList.size))
    (setv eventListenerInterface None)
    (setv index 0)
    (while (< index (self.eventListenerInterfaceList.size))
      (try
        (setv eventListenerInterface (self.eventListenerInterfaceList.get index))
        (stringBuffer.append RawKeyEventHandler.LISTENER_LABEL)
        (stringBuffer.append (str eventListenerInterface))
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.TOSTRING e)))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _RawKeyEventHandler_instance []
  (return (RawKeyEventHandler)))

(lazy_static RawKeyEventHandler "instance" _RawKeyEventHandler_instance)

