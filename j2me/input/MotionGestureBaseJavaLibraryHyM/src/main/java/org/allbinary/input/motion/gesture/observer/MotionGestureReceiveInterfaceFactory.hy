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
; package org.allbinary.input.motion.gesture.observer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass MotionGestureReceiveInterfaceFactory []
  (defn [staticmethod] getInstance []
    (import org.allbinary.input.motion.gesture.observer.ResolveCompleteMotionGestureListener [ResolveCompleteMotionGestureListener])
    (import org.allbinary.input.motion.gesture.observer.NullCompleteMotionGestureReceiver [NullCompleteMotionGestureReceiver])
    (import org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration [MotionGestureConfiguration])
    (import org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory [MotionGestureConfigurationFactory])
    (setv configuration (MotionGestureConfigurationFactory.getInstance))
    (if (not (java_predicate configuration "isExecutingActionsAllowed"))
      (return (NullCompleteMotionGestureReceiver))
      (return (ResolveCompleteMotionGestureListener)))
    None))

; from org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration import MotionGestureConfiguration
; from org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory import MotionGestureConfigurationFactory

