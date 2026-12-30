; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.android.activity
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import android.app.Activity [Activity])
(import org.allbinary.android.GenericMotionEventVerifyInterface [GenericMotionEventVerifyInterface])
(import org.allbinary.game.configuration.event.GameFeatureListenerInterface [GameFeatureListenerInterface])
(import org.allbinary.game.configuration.event.GameInitializedListenerInterface [GameInitializedListenerInterface])
(import org.allbinary.android.activity.SimpleProgressActivityInterface [SimpleProgressActivityInterface])
(import org.allbinary.android.activity.KeyInputViewCompositeInterface [KeyInputViewCompositeInterface])
(defclass [java_inherited_overloads] MidletActivityBase [#* (java_bases Activity GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface)]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn onGameFeatureChange [self #^ GameFeatureEvent gameFeatureEvent]
    (import org.allbinary.game.configuration.event.GameFeatureEvent [GameFeatureEvent])
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    None)
  (defn onGameInitialized [self #^ GameInitializedEvent gameInitializedEvent]
    (import org.allbinary.game.configuration.event.GameInitializedEvent [GameInitializedEvent])
    None)
  (defn onSetProgress [self #^ int value #^ str text]
    None)
  (defn onDismissProgress [self #^ (get list int) animationSequence]
    None)
  (defn onShowProgress [self #^ bool indeterminate #^ (get list int) animationSequence]
    None)
  (defn getRootView [self]
    (import android.view.View [View])
    (raise (RuntimeError)))
  (defn getView [self]
    (import android.view.View [View])
    (raise (RuntimeError)))
  (defn setKeyInputView [self #^ View keyInputView]
    (import android.view.View [View])
    None)
  (defn onGenericMotionEvent [self #^ MotionEvent event]
    (import android.view.MotionEvent [MotionEvent])
    (raise (RuntimeError))))

; from android.view.MotionEvent import MotionEvent
; from android.view.View import View
; from org.allbinary.game.configuration.event.GameFeatureEvent import GameFeatureEvent
; from org.allbinary.game.configuration.event.GameInitializedEvent import GameInitializedEvent
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

