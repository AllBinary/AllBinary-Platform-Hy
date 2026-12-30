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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.RTSLayerLogHelper [RTSLayerLogHelper])
(defclass [java_inherited_overloads] RTSLayerSelectedLogHelper [RTSLayerLogHelper]
  (setv #^ RTSLayerSelectedLogHelper instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonSeps" None))
    (. (vars self) (setdefault "positionStrings" None))
    (. (vars self) (setdefault "TRACKTO_TURNTO" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.positionStrings (PositionStrings.getInstance))
    (setv self.TRACKTO_TURNTO "trackTo:turnTo")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RTSLayerSelectedLogHelper.instanceC))
  (defn setClosestGeographicMapCellHistory [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ BasicArrayList pathsList]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append (. (CommonLabels.getInstance) START))
    (stringBuffer.appendint (pathsList.size))
    (stringBuffer.append " -> ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString pathsList)))
    (self.logUtil.putF (str stringBuffer) self "selected: setClosestGeographicMapCellHistory")
    None)
  (defn trackTo [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition #^ int dx #^ int dy #^ str reason]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append (. (StringUtil.getInstance) (toString nextUnvisitedPathGeographicMapCellPosition)))
    (stringBuffer.append self.positionStrings.DX_LABEL)
    (stringBuffer.appendint dx)
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append self.positionStrings.DY_LABEL)
    (stringBuffer.appendint dy)
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append reason)
    (self.logUtil.putF (str stringBuffer) self "selected: trackTo")
    None)
  (defn turnTo [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ int dx #^ int dy #^ AngleInfo angleInfo #^ int angle #^ NamedAngle movementAngle #^ bool evading #^ int targetAngle]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.math.NamedAngle [NamedAngle])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append " steering - ")
    (stringBuffer.append self.positionStrings.DX_LABEL)
    (stringBuffer.appendint dx)
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append self.positionStrings.DY_LABEL)
    (stringBuffer.appendint dy)
    (stringBuffer.append " angle: ")
    (stringBuffer.appendint angle)
    (stringBuffer.append " movementAngle: ")
    (stringBuffer.append movementAngle.name)
    (stringBuffer.append self.commonSeps.FORWARD_SLASH)
    (stringBuffer.appendshort (- (% (+ (int (movementAngle.getValue)) 32768) 65536) 32768))
    (when (is-not angleInfo None)
      (setv angleIncrement (. (angleInfo.getAngleIncrementInfo) (getAngleIncrement)))
      (stringBuffer.append " angleIncrement: ")
      (stringBuffer.appendshort angleIncrement))
    (stringBuffer.append " Evading: ")
    (stringBuffer.appendboolean evading)
    (self.logUtil.putF (str stringBuffer) self self.TRACKTO_TURNTO)
    None)
  (defn doneMoving [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - done moving 0,0"))) self self.TRACKTO_TURNTO)
    None)
  (defn closeEnough [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - close enough"))) self self.TRACKTO_TURNTO)
    None)
  (defn movingLeft [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - allow movingLeft"))) self self.TRACKTO_TURNTO)
    None)
  (defn movingRight [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - allow movingRight"))) self self.TRACKTO_TURNTO)
    None)
  (defn movingUp [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - allow movingUp"))) self self.TRACKTO_TURNTO)
    None)
  (defn movingDown [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - allow movingDown"))) self self.TRACKTO_TURNTO)
    None)
  (defn currentMoveEnded [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - correct angle, but movement not needed for current deltas so reseting movement angle"))) self self.TRACKTO_TURNTO)
    None)
  (defn evade [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - evade"))) self self.TRACKTO_TURNTO)
    None)
  (defn rotateLeft [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - rotating left"))) self self.TRACKTO_TURNTO)
    None)
  (defn rotateRight [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - rotating right"))) self self.TRACKTO_TURNTO)
    None)
  (defn handle [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ NamedAngle movementAngle]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.NamedAngle [NamedAngle])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - movementAngle: ") (append movementAngle.name) (append self.commonSeps.FORWARD_SLASH) (appendshort (- (% (+ (int (movementAngle.getValue)) 32768) 65536) 32768)))) self self.TRACKTO_TURNTO)
    None)
  (defn noRotation [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " steering - Do not rotate"))) self self.TRACKTO_TURNTO)
    None)
  (defn notOnPath [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ GeographicMapCellHistory geographicMapCellHistory #^ GeographicMapCellPosition currentGeographicMapCellPosition #^ BasicArrayList pathList]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringUtil (StringUtil.getInstance))
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append (. (CommonSeps.getInstance) SPACE)) (appendint (int (geographicMapCellHistory.getTotalVisited))) (append (. (CommonSeps.getInstance) SPACE)) (append (stringUtil.toString currentGeographicMapCellPosition)) (append " - trying to move but not on path: ") (append (stringUtil.toString pathList)))) self "turnTo")
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.math.NamedAngle import NamedAngle
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _RTSLayerSelectedLogHelper_instanceC []
  (return (RTSLayerSelectedLogHelper)))

(lazy_static RTSLayerSelectedLogHelper "instanceC" _RTSLayerSelectedLogHelper_instanceC)

