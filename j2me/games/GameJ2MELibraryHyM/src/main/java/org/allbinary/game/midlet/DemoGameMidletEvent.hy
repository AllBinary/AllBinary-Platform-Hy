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
; package org.allbinary.game.midlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] DemoGameMidletEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "demoGameMidletState" None))
    None)
  (defn _init_fields [self]
    (when (not-in "demoGameMidletState" (vars self))
      (setv self.demoGameMidletState None))
    None)
  (defn __init__ [self anyType demoGameMidletState]
    (__class__._java_defaults self)
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    (setv self.demoGameMidletState demoGameMidletState)
    None)
  (defn init [self anyType]
    (self.setSource anyType)
    None)
  (defn setDemoGameMidletState [self demoGameMidletState]
    (setv self.demoGameMidletState demoGameMidletState)
    None)
  (defn getDemoGameMidletState [self]
    (return self.demoGameMidletState)))


