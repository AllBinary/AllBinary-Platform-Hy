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
; package org.allbinary.input.motion.touch.action
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent [GameKeyCompleteMotionGestureInputEvent])
(defclass [java_inherited_overloads] ReleaseTouchInputToGameKeyEventAction [GameKeyCompleteMotionGestureInputEvent]
  (setv #^ object instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "NONE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (setv self.NONE (. (GameKeyFactory.getInstance) NONE))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is ReleaseTouchInputToGameKeyEventAction.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv ReleaseTouchInputToGameKeyEventAction.instance (ReleaseTouchInputToGameKeyEventAction)))
    (return ReleaseTouchInputToGameKeyEventAction.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (. (super) (__init__ "Release Action" (. (TouchMotionGestureFactory.getInstance) RELEASED) (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance) (getInputMapping))))
    (__class__._init_fields self)
    (try
      (self.setGameKey self.NONE)
      (self.setGameKeyEvent (. (GameKeyEventFactory.getInstance) (getInstanceForInput self self.NONE)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None)
  (defn update [self]
    None))

; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ReleaseTouchInputToGameKeyEventAction_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ReleaseTouchInputToGameKeyEventAction "instance" _ReleaseTouchInputToGameKeyEventAction_instance)

