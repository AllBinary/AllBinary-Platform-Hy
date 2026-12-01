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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullHighScoresSingletonFactory []
  (setv #^ HighScores SINGLETON None)
  (defn [staticmethod] getInstance []
    (return NullHighScoresSingletonFactory.SINGLETON)))

; from org.allbinary.string.CommonStrings import CommonStrings
(defn _NullHighScoresSingletonFactory_SINGLETON []
  (import org.allbinary.game.score.HighScores [HighScores])
  (import org.allbinary.string.CommonStrings [CommonStrings])
  (return (HighScores (. (CommonStrings.getInstance) LOADING) "High Scores Not Loaded" (. (CommonStrings.getInstance) PERIODS))))

(lazy_static NullHighScoresSingletonFactory "SINGLETON" _NullHighScoresSingletonFactory_SINGLETON)

