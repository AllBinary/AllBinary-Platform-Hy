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
; package org.allbinary.graphics.canvas.transition.progress
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.canvas.transition.progress.ProgressRunnable [ProgressRunnable])
(defclass [java_inherited_overloads] TitleProgressBarPortionSetProgressRunnable [ProgressRunnable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ Activity midletActivity #^ ProgressCanvas progressCanvas]
    (__class__._java_defaults self)
    (import android.app.Activity [Activity])
    (. (super) (__init__ midletActivity progressCanvas))
    (__class__._init_fields self)
    None)
  (defn run [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv progressCanvas self.progressCanvas)
      (self.midletActivity.onSetProgress (int (+ (self.progressCanvas.getValue) (java_divide (self.progressCanvas.getMaxValue) (progressCanvas.getPortion)))) (self.progressCanvas.getText))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from android.app.Activity import Activity

