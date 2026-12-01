; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer.capital.event
(import __future__ [annotations])
(import org.allbinary.game.layer.capital.event.CapitalEventHandler [CapitalEventHandler])
(defclass CapitalEventHandlerFactory []
  (setv #^ (get list CapitalEventHandler) capitalEventHandlerArray (* [None] 10))
  (defn [staticmethod] _static_init []
    (for [index (range (- (len CapitalEventHandlerFactory.capitalEventHandlerArray) 1) (- 0 1) (- 1))]
      (setv (get CapitalEventHandlerFactory.capitalEventHandlerArray index) (CapitalEventHandler)))
    None)
  (defn [staticmethod] getInstance [groupInterface]
    (import org.allbinary.game.identification.Group [Group])
    (setv groupId (int (groupInterface.getGroupId)))
    (return (get CapitalEventHandlerFactory.capitalEventHandlerArray groupId)))
  (defn [staticmethod] removeAll []
    (for [index (range (- (len CapitalEventHandlerFactory.capitalEventHandlerArray) 1) (- 0 1) (- 1))]
      (. (get CapitalEventHandlerFactory.capitalEventHandlerArray index) (removeAllListeners)))
    None))

; from org.allbinary.game.identification.Group import Group
(CapitalEventHandlerFactory._static_init)

