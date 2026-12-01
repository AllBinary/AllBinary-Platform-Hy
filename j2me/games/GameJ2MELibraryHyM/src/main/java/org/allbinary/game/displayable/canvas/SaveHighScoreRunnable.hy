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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(defclass SaveHighScoreRunnable [object]
  (defn _init_fields [self]
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (setv self.progressCanvas (ProgressCanvasFactory.getInstance))
    (when (not-in "isLast" (vars self))
      (setv self.isLast False))
    (when (not-in "textBox" (vars self))
      (setv self.textBox None))
    None)
  (defn __init__ [self isLast textBox]
    (import org.allbinary.game.score.displayable.HighScoreTextBox [HighScoreTextBox])
    (__class__._init_fields self)
    (setv self.isLast isLast)
    (setv self.textBox textBox)
    None)
  (defn run [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (try
      (if self.isLast
        (self.textBox.submit)
        (self.textBox.saveHighScore))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.put commonStrings.EXCEPTION self "run" e)
        (self.progressCanvas.end)))
    None))

; from org.allbinary.game.score.displayable.HighScoreTextBox import HighScoreTextBox
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

