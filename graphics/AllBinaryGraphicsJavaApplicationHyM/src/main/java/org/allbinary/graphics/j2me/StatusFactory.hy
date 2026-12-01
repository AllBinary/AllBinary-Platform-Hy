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
; package org.allbinary.graphics.j2me
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StatusFactory []
  (setv #^ StatusFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.SETSTATUS "setStatus")
    (setv self.STATUS_LABEL "Status: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return StatusFactory.instance))
  (defn setStatusNoLog [self status]
    (import org.allbinary.graphics.j2me.MyFrame [MyFrame])
    (MyFrame.statusJLabel.setText status)
    None)
  (defn setStatus [self status]
    (self.setStatusNoLog status)
    (self.logUtil.putF (+ self.STATUS_LABEL status) self self.SETSTATUS)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _StatusFactory_instance []
  (return (StatusFactory)))

(lazy_static StatusFactory "instance" _StatusFactory_instance)

