; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MultiPlayerGameFeatureFactory []
  (setv #^ MultiPlayerGameFeatureFactory instance None)
  (defn [staticmethod] getInstance []
    (return MultiPlayerGameFeatureFactory.instance))
  (defn __init__ [self]
    None)
  (defn addCommands [self #^ object anyType]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (setv canvas anyType)
    (canvas.addCommand gameCommandsFactory.QUIT_COMMAND)
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
(defn _MultiPlayerGameFeatureFactory_instance []
  (return (MultiPlayerGameFeatureFactory)))

(lazy_static MultiPlayerGameFeatureFactory "instance" _MultiPlayerGameFeatureFactory_instance)

