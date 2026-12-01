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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.audio.BaseSoundsFactory [BaseSoundsFactory])
(defclass [java_inherited_overloads] EarlySoundsFactory [BaseSoundsFactory]
  (setv #^ EarlySoundsFactory instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn getSoundInterfaceArray [self]
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (setv soundInterfaceArray (* [None] 2))
    (setv index 0)
    (setv (get soundInterfaceArray (- (setx index (+ index 1)) 1)) (SelectSound.getInstance))
    (setv (get soundInterfaceArray (- (setx index (+ index 1)) 1)) (ErrorSound.getInstance))
    (return soundInterfaceArray))
  (defn [staticmethod] getInstance []
    (return EarlySoundsFactory.instance)))

(defn _EarlySoundsFactory_instance []
  (return (EarlySoundsFactory)))

(lazy_static EarlySoundsFactory "instance" _EarlySoundsFactory_instance)

