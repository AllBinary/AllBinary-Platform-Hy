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
(import org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface [HighScoresCanvasInputProcessorFactoryInterface])
(defclass HighScoresCanvasChangeLevelInputProcessorFactory [HighScoresCanvasInputProcessorFactoryInterface]
  (defn getInstance [self highScoresCanvas]
    (import org.allbinary.game.score.HighScoresCanvasLevelChangeInputProcessor [HighScoresCanvasLevelChangeInputProcessor])
    (import org.allbinary.game.score.displayable.HighScoresCanvas [HighScoresCanvas])
    (return (HighScoresCanvasLevelChangeInputProcessor highScoresCanvas))))

; from org.allbinary.game.score.displayable.HighScoresCanvas import HighScoresCanvas

