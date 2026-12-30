; Generated Code Do Not Modify
; package org.allbinary.game.input.analog
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnalogLocationInput []
  (setv #^ AnalogLocationInput NULL_ANALOG_LOCATION_INPUT None)
  (defn _init_fields [self]
    (when (not-in "playerId" (vars self))
      (setv self.playerId 0))
    (when (not-in "customGPoint" (vars self))
      (setv self.customGPoint None))
    (when (not-in "rz" (vars self))
      (setv self.rz 0))
    (when (not-in "rightTrigger" (vars self))
      (setv self.rightTrigger 0))
    (when (not-in "leftTrigger" (vars self))
      (setv self.leftTrigger 0))
    None)
  (defn __init__ [self #^ int playerId]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (__class__._init_fields self)
    (setv self.playerId playerId)
    (setv self.customGPoint (CustomGPoint 0 0 0))
    None)
  (defn getPlayerId [self]
    (return self.playerId))
  (defn getCustomGPoint [self]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (return self.customGPoint))
  (defn getRz [self]
    (return self.rz))
  (defn setRz [self #^ int rz]
    (setv self.rz rz)
    None)
  (defn getRightTrigger [self]
    (return self.rightTrigger))
  (defn setRightTrigger [self #^ int rightTrigger]
    (setv self.rightTrigger rightTrigger)
    None)
  (defn getLeftTrigger [self]
    (return self.leftTrigger))
  (defn setLeftTrigger [self #^ int leftTrigger]
    (setv self.leftTrigger leftTrigger)
    None))

; from org.allbinary.graphics.CustomGPoint import CustomGPoint
(defn _AnalogLocationInput_NULL_ANALOG_LOCATION_INPUT []
  (return (AnalogLocationInput (- 1))))

(lazy_static AnalogLocationInput "NULL_ANALOG_LOCATION_INPUT" _AnalogLocationInput_NULL_ANALOG_LOCATION_INPUT)

