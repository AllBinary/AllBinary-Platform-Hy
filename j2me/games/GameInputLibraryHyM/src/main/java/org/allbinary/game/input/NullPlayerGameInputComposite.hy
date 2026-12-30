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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.PlayerGameInputCompositeInterface [PlayerGameInputCompositeInterface])
(defclass NullPlayerGameInputComposite [PlayerGameInputCompositeInterface]
  (setv #^ NullPlayerGameInputComposite NULL_PLAYER_GAME_INPUT_COMPOSITE None)
  (defn getName [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn initInputProcessors [self]
    None)
  (defn getPlayerGameInput [self]
    (import org.allbinary.game.input.NoPlayerGameInput [NoPlayerGameInput])
    (return (NoPlayerGameInput.getInstance))))

; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _NullPlayerGameInputComposite_NULL_PLAYER_GAME_INPUT_COMPOSITE []
  (return (NullPlayerGameInputComposite)))

(lazy_static NullPlayerGameInputComposite "NULL_PLAYER_GAME_INPUT_COMPOSITE" _NullPlayerGameInputComposite_NULL_PLAYER_GAME_INPUT_COMPOSITE)

