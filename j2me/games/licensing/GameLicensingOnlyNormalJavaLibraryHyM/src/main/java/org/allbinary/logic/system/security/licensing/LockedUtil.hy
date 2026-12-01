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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.system.security.licensing.LockedUtilInterface [LockedUtilInterface])
(defclass LockedUtil [LockedUtilInterface]
  (setv #^ LockedUtil instance None)
  (defn [staticmethod] getInstance []
    (return LockedUtil.instance))
  (defn isLocked [self]
    (return False))
  (defn isLockedFeature [self lockableFeatrue]
    (return False)))

(defn _LockedUtil_instance []
  (return (LockedUtil)))

(lazy_static LockedUtil "instance" _LockedUtil_instance)

