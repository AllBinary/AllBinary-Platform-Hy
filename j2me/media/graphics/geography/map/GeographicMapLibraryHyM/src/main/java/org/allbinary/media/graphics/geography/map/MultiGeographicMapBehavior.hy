; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(defclass MultiGeographicMapBehavior []
  (defn getCellTypeAt [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (setv size (len geographicMapInterfaceArray))
    (setv cellType GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE)
    (setv index size)
    (while (>= (setx index (- index 1)) 0)
      (setv cellType (. (get geographicMapInterfaceArray index) (getCellTypeAt geographicMapCellPosition)))
      (setv (get geographicMapCellTypeArray index) cellType))
    (return geographicMapCellTypeArray)))


