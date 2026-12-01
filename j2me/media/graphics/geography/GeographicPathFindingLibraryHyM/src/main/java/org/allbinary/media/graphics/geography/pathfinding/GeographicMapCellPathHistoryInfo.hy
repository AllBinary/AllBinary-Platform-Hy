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
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(defclass GeographicMapCellPathHistoryInfo []
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.previousOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.nextUnvisitedOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.nextOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.nextChosenOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getPreviousGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.previousGeographicMapCellPosition))
  (defn setPreviousGeographicMapCellPosition [self previousGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.previousGeographicMapCellPosition previousGeographicMapCellPosition)
    None)
  (defn getPreviousOnPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.previousOnPathGeographicMapCellPosition))
  (defn setPreviousOnPathGeographicMapCellPosition [self previousOnPathGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.previousOnPathGeographicMapCellPosition previousOnPathGeographicMapCellPosition)
    None)
  (defn getNextUnvisitedOnPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.nextUnvisitedOnPathGeographicMapCellPosition))
  (defn setNextUnvisitedOnPathGeographicMapCellPosition [self nextUnvisitedOnPathGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.nextUnvisitedOnPathGeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition)
    None)
  (defn getNextOnPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.nextOnPathGeographicMapCellPosition))
  (defn setNextOnPathGeographicMapCellPosition [self nextOnPathGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.nextOnPathGeographicMapCellPosition nextOnPathGeographicMapCellPosition)
    None)
  (defn getNextChosenOnPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.nextChosenOnPathGeographicMapCellPosition))
  (defn setNextChosenOnPathGeographicMapCellPosition [self nextChosenOnPathGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.nextChosenOnPathGeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition)
    None))

; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory

