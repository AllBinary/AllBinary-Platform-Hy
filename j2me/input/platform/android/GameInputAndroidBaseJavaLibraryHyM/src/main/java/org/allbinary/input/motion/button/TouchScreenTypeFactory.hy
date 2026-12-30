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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchScreenTypeFactory []
  (setv #^ TouchScreenTypeFactory instance None)
  (defn [staticmethod] getInstance []
    (return TouchScreenTypeFactory.instance))
  (defn update [self #^ Activity activity]
    (import org.allbinary.input.motion.button.TouchScreenFactory [TouchScreenFactory])
    (import org.allbinary.input.motion.button.TouchScreenTypesFactory [TouchScreenTypesFactory])
    (import android.app.Activity [Activity])
    (import android.content.res.Configuration [Configuration])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv commonStrings (CommonStrings.getInstance))
    (setv touchScreenFactory (TouchScreenFactory.getInstance))
    (setv touchScreenTypesFactory (TouchScreenTypesFactory.getInstance))
    (setv configuration (. (activity.getResources) (getConfiguration)))
    (setv touchScreen configuration.touchscreen)
    (cond
      (= touchScreen Configuration.TOUCHSCREEN_FINGER)
        (do
          (touchScreenFactory.setTouchScreenType touchScreenTypesFactory.FINGER)
          (when (not (java_predicate touchScreenFactory "isTouch"))
            (PreLogUtil.put "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" self commonStrings.PROCESS)
            (touchScreenFactory.setTouch True)))
      (= touchScreen Configuration.TOUCHSCREEN_STYLUS)
        (do
          (touchScreenFactory.setTouchScreenType touchScreenTypesFactory.STYLUS)
          (when (not (java_predicate touchScreenFactory "isTouch"))
            (PreLogUtil.put "Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it" self commonStrings.PROCESS)
            (touchScreenFactory.setTouch True)))
      (= touchScreen Configuration.TOUCHSCREEN_NOTOUCH)
        (touchScreenFactory.setTouchScreenType touchScreenTypesFactory.NOTOUCH)
      (= touchScreen Configuration.TOUCHSCREEN_UNDEFINED)
        (touchScreenFactory.setTouchScreenType touchScreenTypesFactory.UNDEFINED))
    None))

; from android.app.Activity import Activity
; from android.content.res.Configuration import Configuration
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
(defn _TouchScreenTypeFactory_instance []
  (return (TouchScreenTypeFactory)))

(lazy_static TouchScreenTypeFactory "instance" _TouchScreenTypeFactory_instance)

