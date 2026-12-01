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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import sys)
(import org.allbinary.canvas.Processor [Processor])
(defclass [java_inherited_overloads] MidletExitProcessor [Processor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "midlet" None))
    None)
  (defn _init_fields [self]
    (when (not-in "midlet" (vars self))
      (setv self.midlet None))
    None)
  (defn __init__ [self midlet]
    (__class__._java_defaults self)
    (import javax.microedition.midlet.MIDlet [MIDlet])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.midlet midlet)
    None)
  (defn process [self]
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (exit 0))
    None))

; from javax.microedition.midlet.MIDlet import MIDlet

