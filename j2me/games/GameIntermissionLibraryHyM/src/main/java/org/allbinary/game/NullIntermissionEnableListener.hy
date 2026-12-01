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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.IntermissionEnableListenerInterface [IntermissionEnableListenerInterface])
(defclass NullIntermissionEnableListener [IntermissionEnableListenerInterface]
  (setv #^ IntermissionEnableListenerInterface SINGLETON None)
  (defn [staticmethod] getInstance []
    (return NullIntermissionEnableListener.SINGLETON))
  (defn __init__ [self]
    None)
  (defn notifyIntermission [self enable]
    None))

(defn _NullIntermissionEnableListener_SINGLETON []
  (return (NullIntermissionEnableListener)))

(lazy_static NullIntermissionEnableListener "SINGLETON" _NullIntermissionEnableListener_SINGLETON)

