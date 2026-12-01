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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DemoGameMidletStateFactory []
  (setv #^ DemoGameMidletStateFactory STATE None)
  (defn _init_fields [self]
    (setv self.NONE (DemoGameMidletState))
    (setv self.START_DEMO (DemoGameMidletState))
    (setv self.START_GAME (DemoGameMidletState))
    (setv self.START_INPUT_MAPPING (DemoGameMidletState))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return DemoGameMidletStateFactory.STATE)))

(import org.allbinary.game.midlet.DemoGameMidletState [DemoGameMidletState])
(defn _DemoGameMidletStateFactory_STATE []
  (return (DemoGameMidletStateFactory)))

(lazy_static DemoGameMidletStateFactory "STATE" _DemoGameMidletStateFactory_STATE)

