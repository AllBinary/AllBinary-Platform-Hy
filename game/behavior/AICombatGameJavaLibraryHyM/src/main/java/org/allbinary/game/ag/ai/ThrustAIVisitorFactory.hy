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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThrustAIVisitorFactory []
  (setv #^ ThrustAIVisitor instance None)
  (defn [staticmethod] getInstance []
    (return ThrustAIVisitorFactory.instance)))

(defn _ThrustAIVisitorFactory_instance []
  (import org.allbinary.game.ag.ai.ThrustAIVisitor [ThrustAIVisitor])
  (return (ThrustAIVisitor)))

(lazy_static ThrustAIVisitorFactory "instance" _ThrustAIVisitorFactory_instance)

