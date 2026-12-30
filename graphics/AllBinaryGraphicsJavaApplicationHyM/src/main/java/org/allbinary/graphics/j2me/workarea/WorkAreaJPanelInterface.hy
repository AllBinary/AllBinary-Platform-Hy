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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from java.awt.event.KeyListener import KeyListener
; Java interface
(defclass [java_inherited_overloads] WorkAreaJPanelInterface [KeyListener]
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn deselect [self]
    (raise (NotImplementedError)))
  (defn select [self]
    (raise (NotImplementedError)))
  (defn changeZoom [self #^ int factor]
    (raise (NotImplementedError)))
  (defn explodeAll [self]
    (raise (NotImplementedError)))
  (defn autoRotate [self #^ int increments #^ int totalAngle]
    (raise (NotImplementedError)))
  (defn autoExplode [self #^ int numberOfFrames #^ int explodeType]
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

