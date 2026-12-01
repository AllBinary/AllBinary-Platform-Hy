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
; package org.allbinary.media.graphics.geography.map.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] GeographicMapCellPositionEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "geographicMapCellPosition" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.CellPositionFactory [CellPositionFactory])
    (setv self.geographicMapCellPosition (. (CellPositionFactory.getInstance) NONE))
    None)
  (defn __init__ [self anyType geographicMapCellPosition]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (. (super) (__init__ anyType))
    (__class__._init_fields self)
    (setv self.geographicMapCellPosition geographicMapCellPosition)
    None)
  (defn init [self anyType]
    (self.setSource anyType)
    None)
  (defn setGeographicMapCellPosition [self geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.geographicMapCellPosition geographicMapCellPosition)
    None)
  (defn getGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.geographicMapCellPosition))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "CellPositionEvent: ")
    (stringBuffer.append "\nGeographicMapCellPosition: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString (self.getGeographicMapCellPosition))))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.graphics.CellPositionFactory import CellPositionFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition

