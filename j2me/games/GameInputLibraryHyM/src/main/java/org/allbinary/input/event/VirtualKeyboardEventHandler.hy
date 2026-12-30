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
; package org.allbinary.input.event
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] VirtualKeyboardEventHandler [BasicEventHandler]
  (setv #^ VirtualKeyboardEventHandler gameKeyEventHandler None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "SHOW_EVENT" None))
    (. (vars self) (setdefault "HIDE_EVENT" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (setv self.SHOW_EVENT (VirtualKeyboardEvent (. (BooleanFactory.getInstance) TRUE)))
    (setv self.HIDE_EVENT (VirtualKeyboardEvent (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return VirtualKeyboardEventHandler.gameKeyEventHandler))
  (defn process [self #^ AllBinaryEventObject eventObject #^ EventListenerInterface eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv virtualKeyboardEventListenerInterface eventListenerInterface)
    (virtualKeyboardEventListenerInterface.onVirtualKeyboardEvent eventObject)
    None)
  (defn open [self]
    (try
      (time.sleep (/ 120 1000))
      (self.fireEvent self.SHOW_EVENT)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "open" e)))
    None)
  (defn close [self]
    (try
      (time.sleep (/ 120 1000))
      (self.fireEvent self.HIDE_EVENT)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CLOSE e)))
    None))

; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
(import org.allbinary.input.event.VirtualKeyboardEvent [VirtualKeyboardEvent])
(defn _VirtualKeyboardEventHandler_gameKeyEventHandler []
  (return (VirtualKeyboardEventHandler)))

(lazy_static VirtualKeyboardEventHandler "gameKeyEventHandler" _VirtualKeyboardEventHandler_gameKeyEventHandler)

