;
; AllBinary Open License Version 1
; Copyright (c) 2009 AllBinary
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
; package org.allbinary.android.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.input.motion.MotionEventProcessor [MotionEventProcessor])
(defclass [java_inherited_overloads] TrackballGameInputMotionEventProcessor [MotionEventProcessor]
  (setv #^ TrackballGameInputMotionEventProcessor PROCESSOR None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "listener" None))
    (. (vars self) (setdefault "commonStrings" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener [SingleKeyPressGameKeyFromMotionGestureEventListener])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.listener (SingleKeyPressGameKeyFromMotionGestureEventListener))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return TrackballGameInputMotionEventProcessor.PROCESSOR))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn process [self #^ MotionEvent motionEvent]
    (import android.view.MotionEvent [MotionEvent])
    (import org.allbinary.input.motion.trackball.action.DownTrackballInputToGameKeyEventAction [DownTrackballInputToGameKeyEventAction])
    (import org.allbinary.input.motion.trackball.action.LeftTrackballInputToGameKeyEventAction [LeftTrackballInputToGameKeyEventAction])
    (import org.allbinary.input.motion.trackball.action.RightTrackballInputToGameKeyEventAction [RightTrackballInputToGameKeyEventAction])
    (import org.allbinary.input.motion.trackball.action.UpTrackballInputToGameKeyEventAction [UpTrackballInputToGameKeyEventAction])
    (try
      (setv x (motionEvent.getX))
      (setv y (motionEvent.getY))
      (cond
        (< x 0.0)
          (self.listener.onCompleteMotionGestureInputEvent (LeftTrackballInputToGameKeyEventAction.getInstance))
        (> x 0.0)
          (self.listener.onCompleteMotionGestureInputEvent (RightTrackballInputToGameKeyEventAction.getInstance)))
      (cond
        (< y 0.0)
          (self.listener.onCompleteMotionGestureInputEvent (UpTrackballInputToGameKeyEventAction.getInstance))
        (> y 0.0)
          (self.listener.onCompleteMotionGestureInputEvent (DownTrackballInputToGameKeyEventAction.getInstance)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
    None))

; from android.view.MotionEvent import MotionEvent
; from org.allbinary.game.input.motion.action.SingleKeyPressGameKeyFromMotionGestureEventListener import SingleKeyPressGameKeyFromMotionGestureEventListener
; from org.allbinary.input.motion.trackball.action.DownTrackballInputToGameKeyEventAction import DownTrackballInputToGameKeyEventAction
; from org.allbinary.input.motion.trackball.action.LeftTrackballInputToGameKeyEventAction import LeftTrackballInputToGameKeyEventAction
; from org.allbinary.input.motion.trackball.action.RightTrackballInputToGameKeyEventAction import RightTrackballInputToGameKeyEventAction
; from org.allbinary.input.motion.trackball.action.UpTrackballInputToGameKeyEventAction import UpTrackballInputToGameKeyEventAction
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _TrackballGameInputMotionEventProcessor_PROCESSOR []
  (return (TrackballGameInputMotionEventProcessor)))

(lazy_static TrackballGameInputMotionEventProcessor "PROCESSOR" _TrackballGameInputMotionEventProcessor_PROCESSOR)

