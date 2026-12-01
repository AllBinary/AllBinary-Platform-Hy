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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.score.HighScoresResultsListener [HighScoresResultsListener])
; Java interface
(defclass [java_inherited_overloads] HighScoresHelperBaseInterface [HighScoresResultsListener]
  (defn setSelectedHighScores [self selectedHighScores]
    (raise (NotImplementedError)))
  (defn getHighScoresArray [self]
    (raise (NotImplementedError)))
  (defn getSelectedHighScores [self]
    (raise (NotImplementedError))))


