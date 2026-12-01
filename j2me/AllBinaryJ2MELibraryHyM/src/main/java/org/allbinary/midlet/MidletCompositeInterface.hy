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
; package org.allbinary.midlet
; Java interface
(import __future__ [annotations])
(defclass MidletCompositeInterface []
  (defn setMidlet [self midlet]
    (import javax.microedition.midlet.MIDlet [MIDlet])
    (raise (NotImplementedError)))
  (defn getMidlet [self]
    (raise (NotImplementedError)))
  (defn getDisplayable [self]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (raise (NotImplementedError))))

; from javax.microedition.lcdui.Displayable import Displayable
; from javax.microedition.midlet.MIDlet import MIDlet

