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
(defclass PathFindingNode []
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv self.parent (. (NullUtil.getInstance) NULL_OBJECT))
    (setv self.geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    None)
  (defn __init__ [self parent geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (__class__._init_fields self)
    (setv self.parent parent)
    (self.setGeographicMapCellPositionP geographicMapCellPosition)
    (when (= self.geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (raise (Exception "No GeographicMapCellPosition")))
    None)
  (defn getParentP [self]
    (return self.parent))
  (defn setGeographicMapCellPositionP [self geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.geographicMapCellPosition geographicMapCellPosition)
    None)
  (defn toString [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))
    (stringBuffer.append (. (CommonLabels.getInstance) COLON_SEP))
    (stringBuffer.append " Path: ")
    (stringBuffer.append (str self.geographicMapCellPosition))
    (setv pathFindingNode (self.getParentP))
    (while (is-not pathFindingNode None)
      (stringBuffer.append (str pathFindingNode.geographicMapCellPosition))
      (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
      (setv pathFindingNode (pathFindingNode.getParentP)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.string.CommonLabels import CommonLabels

