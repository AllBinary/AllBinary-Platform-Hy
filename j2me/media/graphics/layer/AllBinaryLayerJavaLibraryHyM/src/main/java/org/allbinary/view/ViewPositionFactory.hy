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
; package org.allbinary.view
(import __future__ [annotations])
(import org.allbinary.view.ViewPositionFactoryInterface [ViewPositionFactoryInterface])
(defclass ViewPositionFactory [ViewPositionFactoryInterface]
  (defn getInstance [self]
    (import org.allbinary.view.ViewPosition [ViewPosition])
    (return (ViewPosition.getInstanceD))))


