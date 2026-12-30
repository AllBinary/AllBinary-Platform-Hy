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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RemoteErrorHighScoresSingletonFactory []
  (setv #^ HighScores SINGLETON None)
  (defn [staticmethod] getInstance []
    (return RemoteErrorHighScoresSingletonFactory.SINGLETON)))

; from org.allbinary.string.CommonStrings import CommonStrings
(defn _RemoteErrorHighScoresSingletonFactory_SINGLETON []
  (import org.allbinary.game.score.HighScores [HighScores])
  (import org.allbinary.string.CommonStrings [CommonStrings])
  (return (HighScores (. (CommonStrings.getInstance) LOADING) "Remote High Scores Did Not Load" (. (CommonStrings.getInstance) PERIODS))))

(lazy_static RemoteErrorHighScoresSingletonFactory "SINGLETON" _RemoteErrorHighScoresSingletonFactory_SINGLETON)

