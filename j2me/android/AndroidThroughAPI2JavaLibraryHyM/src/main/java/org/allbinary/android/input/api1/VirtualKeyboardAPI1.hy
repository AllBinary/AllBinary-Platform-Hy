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
; package org.allbinary.android.input.api1
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.android.input.VirtualKeyboard [VirtualKeyboard])
(import org.allbinary.input.event.VirtualKeyboardEventListenerInterface [VirtualKeyboardEventListenerInterface])
(defclass [java_inherited_overloads] VirtualKeyboardAPI1 [#* (java_bases VirtualKeyboard VirtualKeyboardEventListenerInterface)]
  (setv #^ int MIN_API 1)
  (setv #^ int MAX_API 2)
  (defn __init__ [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (. (super) (__init__))
    None)
  (defn onVirtualKeyboardEvent [self #^ VirtualKeyboardEvent virtualKeyboardEvent]
    (import org.allbinary.input.event.VirtualKeyboardEvent [VirtualKeyboardEvent])
    (java_super_call (super) "onVirtualKeyboardEvent" virtualKeyboardEvent)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (java_super_call (super) "onEvent" eventObject)
    None))

; from android.app.Activity import Activity
; from org.allbinary.input.event.VirtualKeyboardEvent import VirtualKeyboardEvent
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

