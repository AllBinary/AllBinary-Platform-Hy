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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface [CompleteMotionGestureListenerInterface])
(defclass NullCompleteMotionGestureReceiver [CompleteMotionGestureListenerInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF "Null Gesture Reciever" self commonStrings.CONSTRUCTOR)
    None)
  (defn onMotionGestureCompleted [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList

