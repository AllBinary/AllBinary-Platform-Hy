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
; package org.allbinary.game.layer.resources
(import __future__ [annotations])
(defclass OnDemandResourcesFactory []
  (defn size [self]
    (return 0))
  (defn remove [self layerId]
    (import org.allbinary.game.layer.resources.OnDemandResources [OnDemandResources])
    (return OnDemandResources.NULL_ON_DEMAND_RESOURCES)))


