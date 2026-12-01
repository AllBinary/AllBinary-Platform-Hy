; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.game.layer.capital
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.capital.Capital [Capital])
(defclass [java_inherited_overloads] HudCapital [Capital]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "capitalGraphic" None))
    None)
  (defn _init_fields [self]
    (when (not-in "capitalGraphic" (vars self))
      (setv self.capitalGraphic None))
    None)
  (defn __init__ [self moneyGraphic]
    (__class__._java_defaults self)
    (import org.allbinary.game.ag.layer.hud.basic.NumberStringHud [NumberStringHud])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.capitalGraphic moneyGraphic)
    None)
  (defn removeMoney [self points]
    (java_super_call (super) "removeMoney" points)
    (self.capitalGraphic.reduce points)
    None)
  (defn getTotalMoney [self]
    (return (self.capitalGraphic.get)))
  (defn addMoney [self points]
    (java_super_call (super) "addMoney" points)
    (self.capitalGraphic.add points)
    None))

; from org.allbinary.game.ag.layer.hud.basic.NumberStringHud import NumberStringHud

