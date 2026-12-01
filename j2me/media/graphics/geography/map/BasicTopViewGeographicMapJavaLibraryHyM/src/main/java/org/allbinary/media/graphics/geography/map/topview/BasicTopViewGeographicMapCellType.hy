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
; package org.allbinary.media.graphics.geography.map.topview
(import __future__ [annotations])
(defclass BasicTopViewGeographicMapCellType []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "cost" (vars self))
      (setv self.cost 0))
    (when (not-in "types" (vars self))
      (setv self.types None))
    None)
  (defn [staticmethod] createType [name type_ cost]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (setv types (BasicArrayListS 1))
    (types.add type_)
    (return (BasicTopViewGeographicMapCellType name types cost)))
  (defn __init__ [self name types cost]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv size (types.size))
    (setv typeArray (* [0] size))
    (setv typeAsInteger None)
    (setv type_ 0)
    (for [index (range 0 size)]
      (setv typeAsInteger (types.get index))
      (setv type_ (int typeAsInteger))
      (if (is (get (. (GeographicMapCellTypeFactory.getInstance) (getGeographicMapCellTypeArray)) type_) None)
        (RaceTrackGeographicMapCellType name type_ cost 0)
        None)
      (setv (get typeArray index) type_))
    (setv self.name name)
    (setv self.cost cost)
    (setv self.types typeArray)
    None)
  (defn isType [self type_]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (return (self.hasType (type_.getType))))
  (defn hasType [self type_]
    (setv size (len self.types))
    (for [index (range 0 size)]
      (when (= (get self.types index) type_)
        (return True)))
    (return False))
  (defn getTypes [self]
    (return self.types))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringMaker (StringMaker))
    (setv size (len self.types))
    (for [index (range 0 size)]
      (. (stringMaker.appendint (get self.types index)) (append (. (CommonSeps.getInstance) COMMA))))
    (return (str stringMaker)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType import RaceTrackGeographicMapCellType
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListS import BasicArrayListS

