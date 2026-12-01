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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.activity.KeyInputViewCompositeInterface [KeyInputViewCompositeInterface])
(defclass NullKeyInputViewComposite [KeyInputViewCompositeInterface]
  (setv #^ NullKeyInputViewComposite NULL_KEY_INPUT_VIEW_COMPOSITE None)
  (defn setKeyInputView [self keyInputView]
    (import android.view.View [View])
    None)
  (defn getRootView [self]
    (import android.view.View [View])
    (raise (RuntimeError)))
  (defn getView [self]
    (import android.view.View [View])
    (raise (RuntimeError)))
  (defn runOnUiThread [self action]
    None))

; from android.view.View import View
(defn _NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITE []
  (return (NullKeyInputViewComposite)))

(lazy_static NullKeyInputViewComposite "NULL_KEY_INPUT_VIEW_COMPOSITE" _NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITE)

