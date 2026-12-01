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
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(defclass RaceTrackInfo []
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "raceTrackFrictionProperties" (vars self))
      (setv self.raceTrackFrictionProperties None))
    (when (not-in "foregroundBasicColor" (vars self))
      (setv self.foregroundBasicColor None))
    (when (not-in "backgroundBasicColor" (vars self))
      (setv self.backgroundBasicColor None))
    (when (not-in "qualifyTime" (vars self))
      (setv self.qualifyTime 0))
    (when (not-in "worstContinuePosition" (vars self))
      (setv self.worstContinuePosition 0))
    (when (not-in "totalLaps" (vars self))
      (setv self.totalLaps 0))
    None)
  (defn __init__ [self id name raceTrackFrictionProperties foregroundBasicColor backgroundBasicColor qualifyTime worstContinuePosition totalLaps]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (__class__._init_fields self)
    (setv self.id id)
    (setv self.name name)
    (setv self.raceTrackFrictionProperties raceTrackFrictionProperties)
    (setv self.backgroundBasicColor backgroundBasicColor)
    (setv self.foregroundBasicColor foregroundBasicColor)
    (setv self.qualifyTime qualifyTime)
    (setv self.worstContinuePosition worstContinuePosition)
    (setv self.totalLaps totalLaps)
    None)
  (defn getId [self]
    (return self.id))
  (defn setId [self id]
    (setv self.id id)
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self name]
    (setv self.name name)
    None)
  (defn getQualifyTime [self]
    (return self.qualifyTime))
  (defn setQualifyTime [self qualifyTime]
    (setv self.qualifyTime qualifyTime)
    None)
  (defn getWorstContinuePosition [self]
    (return self.worstContinuePosition))
  (defn setWorstContinuePosition [self worstContinuePosition]
    (setv self.worstContinuePosition worstContinuePosition)
    None)
  (defn getTotalLaps [self]
    (return self.totalLaps))
  (defn setTotalLaps [self totalLaps]
    (setv self.totalLaps totalLaps)
    None)
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.foregroundBasicColor))
  (defn setForegroundBasicColor [self foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.foregroundBasicColor foregroundBasicColor)
    None)
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.backgroundBasicColor))
  (defn setBackgroundBasicColor [self backgroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.backgroundBasicColor backgroundBasicColor)
    None)
  (defn getRaceTrackFrictionProperties [self]
    (return self.raceTrackFrictionProperties))
  (defn setRaceTrackFrictionProperties [self raceTrackFrictionProperties]
    (setv self.raceTrackFrictionProperties raceTrackFrictionProperties)
    None))

; from org.allbinary.graphics.color.BasicColor import BasicColor

