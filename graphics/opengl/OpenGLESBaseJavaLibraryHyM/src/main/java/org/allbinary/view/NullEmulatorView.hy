; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.view
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.view.EmulatorViewInterface [EmulatorViewInterface])
(defclass NullEmulatorView [EmulatorViewInterface]
  (setv #^ NullEmulatorView NULL_EMULATOR_VIEW None)
  (defn setMidlet [self midlet]
    (import javax.microedition.midlet.MIDlet [MIDlet])
    None)
  (defn onEmulatorInitComplete [self midletActivity]
    None)
  (defn onSetDisplayable [self displayable]
    (import javax.microedition.lcdui.Displayable [Displayable])
    None))

; from javax.microedition.lcdui.Displayable import Displayable
; from javax.microedition.midlet.MIDlet import MIDlet
(defn _NullEmulatorView_NULL_EMULATOR_VIEW []
  (return (NullEmulatorView)))

(lazy_static NullEmulatorView "NULL_EMULATOR_VIEW" _NullEmulatorView_NULL_EMULATOR_VIEW)

