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
; package org.allbinary.game.score.remote
; Java interface
(import __future__ [annotations])
(defclass RemoteHighScoresProcessorInterface []
  (defn process [self remoteHighScores abeClientInformation gameInfo]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (raise (NotImplementedError))))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface

