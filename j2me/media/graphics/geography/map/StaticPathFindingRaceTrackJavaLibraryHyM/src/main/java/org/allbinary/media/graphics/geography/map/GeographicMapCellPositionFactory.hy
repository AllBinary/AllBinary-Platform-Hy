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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory [GeographicMapCellPositionBaseFactory])
(defclass [java_inherited_overloads] GeographicMapCellPositionFactory [GeographicMapCellPositionBaseFactory]
  (setv #^ (get ABHashtable #(object object)) hashtable None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn getInstance [self geographicMapInterface]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv commonStrings (CommonStrings.getInstance))
    (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv geographicMapCellPositionFactoryCanBeNull (GeographicMapCellPositionFactory.hashtable.get (allBinaryTiledLayer.getDataId)))
    (if (is geographicMapCellPositionFactoryCanBeNull None)
      (do
        (self.logUtil.putF (str (. (StringMaker) (append "Creating GeographicMapCellPositionFactory for TileLayer: ") (appendint (int (int (allBinaryTiledLayer.getDataId)))))) self commonStrings.GET_INSTANCE)
        (setv geographicMapCellPositionFactoryCanBeNull (BasicGeographicMapCellPositionFactory geographicMapInterface))
        (GeographicMapCellPositionFactory.hashtable.put (allBinaryTiledLayer.getDataId) geographicMapCellPositionFactoryCanBeNull)
        (return geographicMapCellPositionFactoryCanBeNull))
      (do
        (self.logUtil.putF (str (. (StringMaker) (append "Reusing GeographicMapCellPositionFactory for TileLayer: ") (appendint (int (int (allBinaryTiledLayer.getDataId)))))) self commonStrings.GET_INSTANCE)
        (return geographicMapCellPositionFactoryCanBeNull)))
    None)
  (defn [staticmethod] getHashtable []
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return GeographicMapCellPositionFactory.hashtable)))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _GeographicMapCellPositionFactory_hashtable []
  (import org.allbinary.logic.StdUtil [StdUtil])
  (import org.allbinary.util.ABHashtable [ABHashtable])
  (return (. (StdUtil.getInstance) (createHashtable))))

(lazy_static GeographicMapCellPositionFactory "hashtable" _GeographicMapCellPositionFactory_hashtable)

