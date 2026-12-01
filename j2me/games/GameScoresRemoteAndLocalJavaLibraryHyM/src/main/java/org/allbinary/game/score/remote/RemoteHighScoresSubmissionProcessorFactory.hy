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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RemoteHighScoresSubmissionProcessorFactory []
  (setv #^ RemoteHighScoresSubmissionProcessorInterface SINGLETON None)
  (defn [staticmethod] getInstance []
    (return RemoteHighScoresSubmissionProcessorFactory.SINGLETON)))

(defn _RemoteHighScoresSubmissionProcessorFactory_SINGLETON []
  (import org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessor [RemoteHighScoresSubmissionProcessor])
  (return (RemoteHighScoresSubmissionProcessor)))

(lazy_static RemoteHighScoresSubmissionProcessorFactory "SINGLETON" _RemoteHighScoresSubmissionProcessorFactory_SINGLETON)

