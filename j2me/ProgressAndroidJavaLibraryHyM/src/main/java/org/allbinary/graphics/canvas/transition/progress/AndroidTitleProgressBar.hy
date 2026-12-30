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
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
(defclass [java_inherited_overloads] AndroidTitleProgressBar [ProgressCanvas]
  (defclass TitleProgressBarSetProgressRunnable [object]
    (defn _init_fields [self]
      (when (not-in "androidTitleProgressBar" (vars self))
        (setv self.androidTitleProgressBar None))
      None)
    (defn __init__ [self #^ AndroidTitleProgressBar androidTitleProgressBar]
      (__class__._init_fields self)
      (setv self.androidTitleProgressBar androidTitleProgressBar)
      None)
    (defn run [self]
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (try
        (setv value (int (self.androidTitleProgressBar.getValue)))
        (self.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress value)
        (except [e Exception]
          (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
      None))
  (defclass TitleProgressBarPortionSetProgressRunnable [object]
    (defn _init_fields [self]
      (when (not-in "androidTitleProgressBar" (vars self))
        (setv self.androidTitleProgressBar None))
      None)
    (defn __init__ [self #^ AndroidTitleProgressBar androidTitleProgressBar]
      (__class__._init_fields self)
      (setv self.androidTitleProgressBar androidTitleProgressBar)
      None)
    (defn run [self]
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (try
        (setv value (int (+ (self.androidTitleProgressBar.getValue) (java_divide (self.androidTitleProgressBar.getMaxValue) self.androidTitleProgressBar.portion))))
        (self.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress value)
        (except [e Exception]
          (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
      None))
  (defclass ShowTitleProgressBarRunnable [object]
    (defn _init_fields [self]
      (when (not-in "androidTitleProgressBar" (vars self))
        (setv self.androidTitleProgressBar None))
      None)
    (defn __init__ [self #^ AndroidTitleProgressBar androidTitleProgressBar]
      (__class__._init_fields self)
      (setv self.androidTitleProgressBar androidTitleProgressBar)
      None)
    (defn run [self]
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (try
        (setv maxValue (int (self.androidTitleProgressBar.getMaxValue)))
        (self.androidTitleProgressBar.progressActivity.onShowTitleProgressBar maxValue False)
        (except [e Exception]
          (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
      None))
  (defclass DismissTitleProgressBarRunnable [object]
    (defn _init_fields [self]
      (when (not-in "androidTitleProgressBar" (vars self))
        (setv self.androidTitleProgressBar None))
      None)
    (defn __init__ [self #^ AndroidTitleProgressBar androidTitleProgressBar]
      (__class__._init_fields self)
      (setv self.androidTitleProgressBar androidTitleProgressBar)
      None)
    (defn run [self]
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (try
        (self.androidTitleProgressBar.progressActivity.onDismissTitleProgressBar)
        (except [e Exception]
          (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "showTitleProgressBarRunnable" None))
    (. (vars self) (setdefault "dismissTitleProgressBarRunnable" None))
    (. (vars self) (setdefault "progressDialogPortionSetProgressRunnable" None))
    (. (vars self) (setdefault "progressDialogSetProgressRunnable" None))
    (. (vars self) (setdefault "progressActivity" None))
    (. (vars self) (setdefault "portion" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.android.activity.NullProgressActivity [NullProgressActivity])
    (setv self.showTitleProgressBarRunnable (java_new_inner self AndroidTitleProgressBar.ShowTitleProgressBarRunnable self))
    (setv self.dismissTitleProgressBarRunnable (java_new_inner self AndroidTitleProgressBar.DismissTitleProgressBarRunnable self))
    (setv self.progressDialogPortionSetProgressRunnable (java_new_inner self AndroidTitleProgressBar.TitleProgressBarPortionSetProgressRunnable self))
    (setv self.progressDialogSetProgressRunnable (java_new_inner self AndroidTitleProgressBar.TitleProgressBarSetProgressRunnable self))
    (setv self.progressActivity NullProgressActivity.NULL_PROGRESS_ACTIVITY)
    (setv self.portion 0)
    None)
  (defn __init__ [self #^ str title #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ title backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    None)
  (defn init [self #^ ProgressActivityInterface activity]
    (import org.allbinary.android.activity.ProgressActivityInterface [ProgressActivityInterface])
    (setv self.progressActivity activity)
    None)
  (defn isInitialized [self]
    (import org.allbinary.android.activity.NullProgressActivity [NullProgressActivity])
    (if (is-not self.progressActivity NullProgressActivity.NULL_PROGRESS_ACTIVITY)
      (return True)
      (return False))
    None)
  (defn start [self]
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.START_METHOD_NAME)
      (java_super_call (super) "start")
      (self.progressActivity.runOnUiThread self.showTitleProgressBarRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e)))
    None)
  (defn end [self]
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.END_METHOD_NAME)
      (self.progressActivity.runOnUiThread self.dismissTitleProgressBarRunnable)
      (java_super_call (super) "end")
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.END_METHOD_NAME e)))
    None)
  (defn addPortion [self #^ int value #^ str text #^ int index]
    (try
      (java_super_call (super) "addPortion" value text index)
      (setv self.portion value)
      (self.progressActivity.runOnUiThread self.progressDialogPortionSetProgressRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))
    None)
  (defn addNormalPortion [self #^ int value #^ str text]
    (try
      (java_super_call (super) "addNormalPortion" value text)
      (setv self.portion value)
      (self.progressActivity.runOnUiThread self.progressDialogPortionSetProgressRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))
    None)
  (defn setValue [self #^ int value]
    (try
      (java_super_call (super) "setValue" value)
      (self.progressActivity.runOnUiThread self.progressDialogSetProgressRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "setValue" e)))
    None)
  (defn waitUntilDisplayed [self]
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.android.activity.NullProgressActivity import NullProgressActivity
; from org.allbinary.android.activity.ProgressActivityInterface import ProgressActivityInterface
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

