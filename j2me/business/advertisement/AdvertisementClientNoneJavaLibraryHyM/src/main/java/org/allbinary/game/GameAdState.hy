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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.advertisement.GameAdStateBase [GameAdStateBase])
(import org.allbinary.input.event.VirtualKeyboardEventListenerInterface [VirtualKeyboardEventListenerInterface])
(defclass [java_inherited_overloads] GameAdState [#* (java_bases GameAdStateBase VirtualKeyboardEventListenerInterface)]
  (defn __init__ [self adConfiguration]
    (import org.allbinary.business.advertisement.AdConfiguration [AdConfiguration])
    (import org.allbinary.input.event.VirtualKeyboardEventHandler [VirtualKeyboardEventHandler])
    (. (super) (__init__ adConfiguration))
    (. (VirtualKeyboardEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn onVirtualKeyboardEvent [self virtualKeyboardEvent]
    (import org.allbinary.input.event.VirtualKeyboardEvent [VirtualKeyboardEvent])
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (java_super_call (super) "onEvent" eventObject)
    None))

; from org.allbinary.business.advertisement.AdConfiguration import AdConfiguration
; from org.allbinary.input.event.VirtualKeyboardEvent import VirtualKeyboardEvent
; from org.allbinary.input.event.VirtualKeyboardEventHandler import VirtualKeyboardEventHandler
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

