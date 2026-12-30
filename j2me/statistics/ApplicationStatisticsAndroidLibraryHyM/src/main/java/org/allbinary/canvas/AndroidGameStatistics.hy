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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.canvas.BaseGameStatistics [BaseGameStatistics])
(defclass [java_inherited_overloads] AndroidGameStatistics [BaseGameStatistics]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "view" None))
    (. (vars self) (setdefault "totalOnDraws" 0))
    (. (vars self) (setdefault "ANDROID_STRING_ARRAY" None))
    (. (vars self) (setdefault "TOTAL_ONDRAWS" None))
    (. (vars self) (setdefault "ONDRAWS_RATE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.android.view.BaseViewWrapper [BaseViewWrapper])
    (setv self.view BaseViewWrapper.NULL_VIEW_WRAPPER)
    (when (not-in "totalOnDraws" (vars self))
      (setv self.totalOnDraws 0))
    (setv self.ANDROID_STRING_ARRAY (* [None] 14))
    (setv self.TOTAL_ONDRAWS " Total onDraws: ")
    (setv self.ONDRAWS_RATE " onDraws(/10) Sec: ")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv stringUtil (StringUtil.getInstance))
    (for [index (range 0 (len self.ANDROID_STRING_ARRAY))]
      (setv (get self.ANDROID_STRING_ARRAY index) stringUtil.EMPTY_STRING))
    None)
  (defn initView [self #^ View view]
    (import android.view.View [View])
    (import org.allbinary.android.view.ViewWrapper [ViewWrapper])
    (java_super_call (super) "init")
    (setv self.view (ViewWrapper view))
    (setv self.totalOnDraws 0)
    None)
  (defn process [self]
    (self.view.postInvalidate)
    None)
  (defn nextOnDraw [self]
    (setv self.totalOnDraws (if (!= self.totalOnDraws 9223372036854775807) (+ self.totalOnDraws 1) (- 9223372036854775808)))
    None)
  (defn toStringArray [self]
    (setv stringArray (java_super_call (super) "toStringArray"))
    (for [index (range 0 (len stringArray))]
      (setv (get self.ANDROID_STRING_ARRAY index) (get stringArray index)))
    (setv totalTime (. (self.getTimeDelayHelper) (getElapsed self.gameTickTimeDelayHelper.startTime)))
    (setv totalTime (java_ldiv totalTime 10000))
    (setv (get self.ANDROID_STRING_ARRAY 10) self.TOTAL_ONDRAWS)
    (self.ANDROID_STRING_ARRAY.__setitem__ 11 (str self.totalOnDraws))
    (setv (get self.ANDROID_STRING_ARRAY 12) self.ONDRAWS_RATE)
    (self.ANDROID_STRING_ARRAY.__setitem__ 13 (str (java_ldiv self.totalOnDraws totalTime)))
    (return self.ANDROID_STRING_ARRAY))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv totalTime (. (self.getTimeDelayHelper) (getElapsed self.gameTickTimeDelayHelper.startTime)))
    (setv totalTime (java_ldiv totalTime 1000))
    (if (> totalTime 0)
      (do
        (setv stringBuffer (StringMaker))
        (stringBuffer.append (java_super_call (super) "toStringAt" totalTime))
        (when (> self.totalOnDraws 0)
          (stringBuffer.append self.TOTAL_ONDRAWS)
          (stringBuffer.append (str self.totalOnDraws))
          (stringBuffer.append self.ONDRAWS_RATE)
          (setv drawsOverTime (str (java_ldiv self.totalOnDraws totalTime)))
          (stringBuffer.append drawsOverTime))
        (return (str stringBuffer)))
      (return self.NOT))
    None)
  (defn __str__ [self]
    (return (self.toString))))

; from android.view.View import View
; from org.allbinary.android.view.BaseViewWrapper import BaseViewWrapper
; from org.allbinary.android.view.ViewWrapper import ViewWrapper
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

