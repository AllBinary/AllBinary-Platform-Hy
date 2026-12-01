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
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
(defclass [java_inherited_overloads] NoTimeDelayHelper [TimeDelayHelper]
  (setv #^ NoTimeDelayHelper SINGLETON None)
  (defn __init__ [self]
    (. (super) (__init__ 0))
    None)
  (defn isTimeTNT [self]
    (return True))
  (defn isTimeSinceTNT [self delay]
    (return True))
  (defn isTime [self currentTime]
    (return True))
  (defn isTimeSince [self delay currentTime]
    (return True)))

(defn _NoTimeDelayHelper_SINGLETON []
  (return (NoTimeDelayHelper)))

(lazy_static NoTimeDelayHelper "SINGLETON" _NoTimeDelayHelper_SINGLETON)

