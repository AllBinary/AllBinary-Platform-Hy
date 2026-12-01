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
; package org.allbinary.graphics.j2me.workarea
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
; from java.awt.event.KeyListener import KeyListener
; Java interface
(defclass [java_inherited_overloads] WorkAreaJPanelInterface [KeyListener]
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn deselect [self]
    (raise (NotImplementedError)))
  (defn select [self]
    (raise (NotImplementedError)))
  (defn changeZoom [self factor]
    (raise (NotImplementedError)))
  (defn explodeAll [self]
    (raise (NotImplementedError)))
  (defn autoRotate [self increments totalAngle]
    (raise (NotImplementedError)))
  (defn autoExplode [self numberOfFrames explodeType]
    (raise (NotImplementedError)))
  (defn autoMirror [self]
    (raise (NotImplementedError)))
  (defn play [self]
    (raise (NotImplementedError)))
  (defn stop [self]
    (raise (NotImplementedError)))
  (defn isPlaying [self]
    (raise (NotImplementedError)))
  (defn toDocument [self]
    (import org.w3c.dom.Document [Document])
    (raise (NotImplementedError))))

; from org.w3c.dom.Document import Document

