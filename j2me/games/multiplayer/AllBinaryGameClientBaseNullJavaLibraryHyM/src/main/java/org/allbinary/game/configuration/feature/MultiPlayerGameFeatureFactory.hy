; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MultiPlayerGameFeatureFactory []
  (setv #^ MultiPlayerGameFeatureFactory instance None)
  (defn [staticmethod] getInstance []
    (return MultiPlayerGameFeatureFactory.instance))
  (defn __init__ [self]
    None)
  (defn addCommands [self anyType]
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

