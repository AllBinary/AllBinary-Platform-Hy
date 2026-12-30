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
; package org.allbinary.android.input.api3
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.android.input.VirtualKeyboard [VirtualKeyboard])
(import org.allbinary.input.event.VirtualKeyboardEventListenerInterface [VirtualKeyboardEventListenerInterface])
(defclass [java_inherited_overloads] VirtualKeyboardAPI3 [#* (java_bases VirtualKeyboard VirtualKeyboardEventListenerInterface)]
  (setv #^ int MAX_API 2147483647)
  (setv #^ int MIN_API 3)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "virtualKeyboard" False))
    (. (vars self) (setdefault "activity" None))
    (. (vars self) (setdefault "showVirtualKeyboardRunnable" None))
    (. (vars self) (setdefault "hideVirtualKeyboardRunnable" None))
    None)
  (defn _init_fields [self]
    (when (not-in "virtualKeyboard" (vars self))
      (setv self.virtualKeyboard False))
    (when (not-in "activity" (vars self))
      (setv self.activity None))
    (when (not-in "showVirtualKeyboardRunnable" (vars self))
      (setv self.showVirtualKeyboardRunnable None))
    (when (not-in "hideVirtualKeyboardRunnable" (vars self))
      (setv self.hideVirtualKeyboardRunnable None))
    None)
  (defn __init__ [self #^ Activity activity]
    (__class__._java_defaults self)
    (import org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable [ShowVirtualKeyboardRunnable])
    (import org.allbinary.android.input.api3.HideVirtualKeyboardRunnable [HideVirtualKeyboardRunnable])
    (import android.app.Activity [Activity])
    (import org.allbinary.input.event.VirtualKeyboardEventHandler [VirtualKeyboardEventHandler])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.activity activity)
    (setv self.showVirtualKeyboardRunnable (ShowVirtualKeyboardRunnable self.activity))
    (setv self.hideVirtualKeyboardRunnable (HideVirtualKeyboardRunnable self.activity))
    (setv virtualKeyboardEventHandler (VirtualKeyboardEventHandler.getInstance))
    (virtualKeyboardEventHandler.removeAllListeners)
    (virtualKeyboardEventHandler.addListenerInterface self)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onVirtualKeyboardEvent [self #^ VirtualKeyboardEvent virtualKeyboardEvent]
    (import org.allbinary.input.event.VirtualKeyboardEvent [VirtualKeyboardEvent])
    (setv isShow (virtualKeyboardEvent.getSource))
    (if isShow
      (self.showVirtualKeyboard)
      (self.hideVirtualKeyboard))
    None)
  (defn forceHide [self]
    (self.hideVirtualKeyboard)
    None)
  (defn hide [self]
    (when self.virtualKeyboard
      (self.forceHide))
    None)
  (defn showVirtualKeyboard [self]
    (self.activity.runOnUiThread self.showVirtualKeyboardRunnable)
    (setv self.virtualKeyboard True)
    None)
  (defn hideVirtualKeyboard [self]
    (self.activity.runOnUiThread self.hideVirtualKeyboardRunnable)
    (setv self.virtualKeyboard False)
    None))

; from android.app.Activity import Activity
; from org.allbinary.input.event.VirtualKeyboardEvent import VirtualKeyboardEvent
; from org.allbinary.input.event.VirtualKeyboardEventHandler import VirtualKeyboardEventHandler
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings

