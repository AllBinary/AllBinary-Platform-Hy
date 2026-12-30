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
; package org.allbinary.input.motion.gyro.action
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent [GameKeyCompleteMotionGestureInputEvent])
(defclass [java_inherited_overloads] RollRightOrientationInputToGameKeyEventAction [GameKeyCompleteMotionGestureInputEvent]
  (setv #^ object instance None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is RollRightOrientationInputToGameKeyEventAction.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv RollRightOrientationInputToGameKeyEventAction.instance (RollRightOrientationInputToGameKeyEventAction)))
    (return RollRightOrientationInputToGameKeyEventAction.instance))
  (defn __init__ [self]
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.input.gyro.OrientationMotionGestureFactory [OrientationMotionGestureFactory])
    (. (super) (__init__ "Roll Right Action" (. (OrientationMotionGestureFactory.getInstance) ROLL_RIGHT) (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance) (getInputMapping))))
    None))

; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.input.gyro.OrientationMotionGestureFactory import OrientationMotionGestureFactory
; from org.allbinary.logic.NullUtil import NullUtil
(defn _RollRightOrientationInputToGameKeyEventAction_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static RollRightOrientationInputToGameKeyEventAction "instance" _RollRightOrientationInputToGameKeyEventAction_instance)

