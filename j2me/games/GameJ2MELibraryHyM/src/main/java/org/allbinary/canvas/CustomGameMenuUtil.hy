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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(defclass CustomGameMenuUtil []
  (defn [staticmethod] add [canvas]
    (import org.allbinary.AppletUtil [AppletUtil])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (cond
      (AppletUtil.isAppletLoader canvas)
        None
      (java_predicate J2MEUtil "isHTML")
        None
      True
        (canvas.addCommand gameCommandsFactory.EXIT_COMMAND))
    None))

; from org.allbinary.AppletUtil import AppletUtil
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas

