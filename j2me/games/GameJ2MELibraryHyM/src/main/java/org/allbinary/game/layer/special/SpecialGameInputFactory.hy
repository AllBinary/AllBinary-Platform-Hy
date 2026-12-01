; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.layer.special
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SpecialGameInputFactory []
  (setv #^ SpecialGameInput NO_SPECIAL_GAME_INPUT None))

(defn _SpecialGameInputFactory_NO_SPECIAL_GAME_INPUT []
  (import org.allbinary.game.layer.special.SpecialGameInput [SpecialGameInput])
  (return (SpecialGameInput)))

(lazy_static SpecialGameInputFactory "NO_SPECIAL_GAME_INPUT" _SpecialGameInputFactory_NO_SPECIAL_GAME_INPUT)

