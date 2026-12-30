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
; package org.allbinary.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CompleteMotionGestureInputToGameMotionGestureInput []
  (setv #^ CompleteMotionGestureInputToGameMotionGestureInput instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CompleteMotionGestureInputToGameMotionGestureInput.instance))
  (defn init [self]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration [MotionGestureConfiguration])
    (import org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory [MotionGestureConfigurationFactory])
    (import org.allbinary.input.motion.touch.action.DiagonalDownLeftTouchInputToGameKeyEventAction [DiagonalDownLeftTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.DiagonalDownRightTouchInputToGameKeyEventAction [DiagonalDownRightTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.DiagonalUpLeftTouchInputToGameKeyEventAction [DiagonalUpLeftTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.DiagonalUpRightTouchInputToGameKeyEventAction [DiagonalUpRightTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction [DownTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.LeftTouchInputToGameKeyEventAction [LeftTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction [ReleaseTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.RightTouchInputToGameKeyEventAction [RightTouchInputToGameKeyEventAction])
    (import org.allbinary.input.motion.touch.action.UpTouchInputToGameKeyEventAction [UpTouchInputToGameKeyEventAction])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (PreLogUtil.put "Compound Motion Gestures" self commonStrings.INIT)
      (setv motionGestureConfiguration (MotionGestureConfigurationFactory.getInstance))
      (setv touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.DIAGONAL_DOWN_LEFT)
      (motionGestureConfiguration.addMotionGestureAction list_ (DiagonalDownLeftTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT)
      (motionGestureConfiguration.addMotionGestureAction list_ (DiagonalDownRightTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.DIAGONAL_UP_LEFT)
      (motionGestureConfiguration.addMotionGestureAction list_ (DiagonalUpLeftTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.DIAGONAL_UP_RIGHT)
      (motionGestureConfiguration.addMotionGestureAction list_ (DiagonalUpRightTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.LEFT)
      (motionGestureConfiguration.addMotionGestureAction list_ (LeftTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.RIGHT)
      (motionGestureConfiguration.addMotionGestureAction list_ (RightTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.DOWN)
      (motionGestureConfiguration.addMotionGestureAction list_ (DownTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.UP)
      (motionGestureConfiguration.addMotionGestureAction list_ (UpTouchInputToGameKeyEventAction.getInstance))
      (setv list_ (BasicArrayListD))
      (list_.add touchMotionGestureFactory.RELEASED)
      (motionGestureConfiguration.addMotionGestureAction list_ (ReleaseTouchInputToGameKeyEventAction.getInstance))
      (except [e Exception]
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.INIT e)))
    None))

; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration import MotionGestureConfiguration
; from org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory import MotionGestureConfigurationFactory
; from org.allbinary.input.motion.touch.action.DiagonalDownLeftTouchInputToGameKeyEventAction import DiagonalDownLeftTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.DiagonalDownRightTouchInputToGameKeyEventAction import DiagonalDownRightTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.DiagonalUpLeftTouchInputToGameKeyEventAction import DiagonalUpLeftTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.DiagonalUpRightTouchInputToGameKeyEventAction import DiagonalUpRightTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.DownTouchInputToGameKeyEventAction import DownTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.LeftTouchInputToGameKeyEventAction import LeftTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction import ReleaseTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.RightTouchInputToGameKeyEventAction import RightTouchInputToGameKeyEventAction
; from org.allbinary.input.motion.touch.action.UpTouchInputToGameKeyEventAction import UpTouchInputToGameKeyEventAction
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _CompleteMotionGestureInputToGameMotionGestureInput_instance []
  (return (CompleteMotionGestureInputToGameMotionGestureInput)))

(lazy_static CompleteMotionGestureInputToGameMotionGestureInput "instance" _CompleteMotionGestureInputToGameMotionGestureInput_instance)

