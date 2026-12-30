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
; package org.allbinary.android.api5
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.api1.ActivityFractureUtilAPI1 [ActivityFractureUtilAPI1])
(defclass [java_inherited_overloads] ActivityFractureUtilAPI5 [ActivityFractureUtilAPI1]
  (setv #^ ActivityFractureUtilAPI5 instance5 None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "FEATURE_TOUCHSCREEN_MULTITOUCH" None))
    (. (vars self) (setdefault "FEATURE_TOUCHSCREEN" None))
    (. (vars self) (setdefault "FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT" None))
    None)
  (defn _init_fields [self]
    (setv self.FEATURE_TOUCHSCREEN_MULTITOUCH "android.hardware.touchscreen.multitouch")
    (setv self.FEATURE_TOUCHSCREEN "android.hardware.touchscreen")
    (setv self.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT "android.hardware.touchscreen.multitouch.distinct")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ActivityFractureUtilAPI5.instance5))
  (defn process [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (import org.allbinary.input.motion.button.TouchScreenTypeFactory [TouchScreenTypeFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.input.motion.button.TouchScreenFactory [TouchScreenFactory])
    (setv touchScreenFactory (TouchScreenFactory.getInstance))
    (setv touchScreenTypeFactory (TouchScreenTypeFactory.getInstance))
    (touchScreenFactory.setTouch (self.isTouch activity))
    (touchScreenFactory.setMultiTouch (self.isMultiTouch activity))
    (touchScreenFactory.setMultiTouchDistinct (self.isMultiTouchDistinct activity))
    (touchScreenTypeFactory.update activity)
    (setv commonStrings (CommonStrings.getInstance))
    (PreLogUtil.put (str touchScreenFactory) self commonStrings.PROCESS)
    None)
  (defn isTouch [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (return (self.isFeature activity self.FEATURE_TOUCHSCREEN)))
  (defn isMultiTouch [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (return (self.isFeature activity self.FEATURE_TOUCHSCREEN_MULTITOUCH)))
  (defn isMultiTouchDistinct [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (return (self.isFeature activity self.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT)))
  (defn isFeature [self #^ Activity activity #^ str property]
    (import android.app.Activity [Activity])
    (return (. (activity.getPackageManager) (hasSystemFeature property)))))

; from android.app.Activity import Activity
; from org.allbinary.input.motion.button.TouchScreenTypeFactory import TouchScreenTypeFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
(defn _ActivityFractureUtilAPI5_instance5 []
  (return (ActivityFractureUtilAPI5)))

(lazy_static ActivityFractureUtilAPI5 "instance5" _ActivityFractureUtilAPI5_instance5)

