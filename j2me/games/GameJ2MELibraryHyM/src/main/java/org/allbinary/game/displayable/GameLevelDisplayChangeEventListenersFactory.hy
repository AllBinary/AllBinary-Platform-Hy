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
; package org.allbinary.game.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameLevelDisplayChangeEventListenersFactory []
  (setv #^ GameLevelDisplayChangeEventListenersFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameLevelDisplayChangeEventListenersFactory.instance))
  (defn add [self displayChangeEventListener]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventListener [DisplayChangeEventListener])
    (self.list_.add displayChangeEventListener)
    (. (DisplayChangeEventHandler.getInstance) (addListenerInterface displayChangeEventListener))
    None)
  (defn clear [self]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventListener [DisplayChangeEventListener])
    (import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
    (setv displayChangeEventHandler (DisplayChangeEventHandler.getInstance))
    (setv displayChangeEventListener None)
    (setv index (self.list_.size))
    (while (>= (setx index (- index 1)) 0)
      (setv displayChangeEventListener (get self.list_.objectArray index))
      (displayChangeEventHandler.removeListener displayChangeEventListener))
    (self.list_.clear)
    None))

; from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
; from org.allbinary.graphics.displayable.event.DisplayChangeEventListener import DisplayChangeEventListener
; from org.allbinary.logic.util.event.handler.BasicEventHandler import BasicEventHandler
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _GameLevelDisplayChangeEventListenersFactory_instance []
  (return (GameLevelDisplayChangeEventListenersFactory)))

(lazy_static GameLevelDisplayChangeEventListenersFactory "instance" _GameLevelDisplayChangeEventListenersFactory_instance)

