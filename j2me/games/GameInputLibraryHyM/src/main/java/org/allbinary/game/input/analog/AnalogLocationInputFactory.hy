; Generated Code Do Not Modify
; package org.allbinary.game.input.analog
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnalogLocationInputFactory []
  (setv #^ AnalogLocationInputFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return AnalogLocationInputFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn addPlayer [self #^ int playerInputId]
    (import org.allbinary.game.input.analog.AnalogLocationInput [AnalogLocationInput])
    (import org.allbinary.game.input.analog.AnalogLocationInput [AnalogLocationInput])
    (import org.allbinary.game.input.analog.AnalogLocationInput [AnalogLocationInput])
    (setv analogLocationInput AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT)
    (when (< playerInputId (self.list_.size))
      (setv analogLocationInput (self.list_.get playerInputId)))
    (when (is analogLocationInput AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT)
      (setv analogLocationInput (AnalogLocationInput playerInputId))
      (self.list_.add analogLocationInput))
    None)
  (defn getInstanceForPlayer [self #^ int playerInputId]
    (return (self.list_.get playerInputId)))
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _AnalogLocationInputFactory_instance []
  (return (AnalogLocationInputFactory)))

(lazy_static AnalogLocationInputFactory "instance" _AnalogLocationInputFactory_instance)

