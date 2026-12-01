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
  (defn onGameFeatureChange [self gameFeatureEvent]
    (import org.allbinary.game.configuration.event.GameFeatureEvent [GameFeatureEvent])
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    None)
  (defn onGameInitialized [self gameInitializedEvent]
    (import org.allbinary.game.configuration.event.GameInitializedEvent [GameInitializedEvent])
    None)
  (defn onSetProgress [self value text]
    None)
  (defn onDismissProgress [self animationSequence]
    None)
  (defn onShowProgress [self indeterminate animationSequence]
    None)
  (defn getRootView [self]
    (import android.view.View [View])
    (raise (RuntimeError)))
  (defn getView [self]
    (import android.view.View [View])
    (raise (RuntimeError)))
  (defn setKeyInputView [self keyInputView]
    (import android.view.View [View])
    None)
  (defn onGenericMotionEvent [self event]
    (import android.view.MotionEvent [MotionEvent])
    (raise (RuntimeError))))

; from android.view.MotionEvent import MotionEvent
; from android.view.View import View
; from org.allbinary.game.configuration.event.GameFeatureEvent import GameFeatureEvent
; from org.allbinary.game.configuration.event.GameInitializedEvent import GameInitializedEvent
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

