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
(import org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface [AllBinaryEventObjectFactoryInterface])
(defclass MotionEventFactory [AllBinaryEventObjectFactoryInterface]
  (setv #^ int index 0)
  (defn _init_fields [self]
    (when (not-in "source" (vars self))
      (setv self.source None))
    (when (not-in "id" (vars self))
      (setv self.id 0))
    None)
  (defn __init__ [self #^ object source #^ int id]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (__class__._init_fields self)
    (setv self.source source)
    (setv self.id id)
    (setv MotionEventFactory.index (. (TouchMotionGestureFactory.getInstance) LAST_MOTION (getId)))
    None)
  (defn getInstance [self]
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (setv inputFactory (InputFactory.getInstance))
    (setv input (inputFactory.getInstanceById (or (setattr MotionEventFactory "index" (if (< (setx _jo0 MotionEventFactory.index) 1073741823) (+ _jo0 1) (if (!= _jo0 2147483647) (+ _jo0 1) (- 2147483648)))) _jo0)))
    (if (is input inputFactory.NO_INPUT)
      (return (MotionGestureEvent self.source self.id (. (TouchMotionGestureFactory.getInstance) NO_MOTION)))
      (return (MotionGestureEvent self.source self.id input)))
    None))

; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

