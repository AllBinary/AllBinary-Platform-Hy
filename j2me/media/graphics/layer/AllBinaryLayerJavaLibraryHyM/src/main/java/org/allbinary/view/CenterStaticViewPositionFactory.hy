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
(defclass CenterStaticViewPositionFactory []
  (defn __init__ [self]
    None)
  (defn getInstance [self z]
    (import org.allbinary.view.StaticViewPosition [StaticViewPosition])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (return (StaticViewPosition (>> (displayInfoSingleton.getLastWidth) 1) (>> (displayInfoSingleton.getLastHeight) 1) z))))

; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton

