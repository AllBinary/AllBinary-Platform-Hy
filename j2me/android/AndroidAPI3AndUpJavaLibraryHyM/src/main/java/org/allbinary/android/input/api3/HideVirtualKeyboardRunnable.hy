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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass HideVirtualKeyboardRunnable [object]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "activity" (vars self))
      (setv self.activity None))
    None)
  (defn __init__ [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (__class__._init_fields self)
    (setv self.activity activity)
    None)
  (defn run [self]
    (import android.content.Context [Context])
    (import android.os.IBinder [IBinder])
    (import android.view.View [View])
    (import android.view.inputmethod.InputMethodManager [InputMethodManager])
    (import org.allbinary.android.activity.ViewCompositeInterface [ViewCompositeInterface])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv inputMethodManager (self.activity.getSystemService Context.INPUT_METHOD_SERVICE))
      (setv viewCompositeInterface self.activity)
      (when (is viewCompositeInterface None)
        (ForcedLogUtil.log "Activity Null" self))
      (setv view (viewCompositeInterface.getView))
      (when (is (view.getWindowToken) None)
        (self.logUtil.putF "Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window" self commonStrings.RUN)
        (return))
      (setv token (view.getWindowToken))
      (inputMethodManager.hideSoftInputFromWindow token 0)
      (except [e Exception]
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
    None))

; from android.app.Activity import Activity
; from android.content.Context import Context
; from android.os.IBinder import IBinder
; from android.view.View import View
; from android.view.inputmethod.InputMethodManager import InputMethodManager
; from org.allbinary.android.activity.ViewCompositeInterface import ViewCompositeInterface
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

