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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.input.PlayerGameInputCompositeInterface [PlayerGameInputCompositeInterface])
(import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
(defclass [java_inherited_overloads] PlayerGameInputGameLayer [#* (java_bases AllBinaryGameLayer PlayerGameInputCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "playerGameInput" None))
    None)
  (defn _init_fields [self]
    (when (not-in "playerGameInput" (vars self))
      (setv self.playerGameInput None))
    None)
  (defn __init__ [self #^ int playerInputId]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.view.StaticViewPosition [StaticViewPosition])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING) (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) 0 0) (StaticViewPosition 0 0 0)))
    (__class__._init_fields self)
    (setv self.playerGameInput (PlayerGameInput (self.getGameKeyEventList) (BasicArrayListD) playerInputId))
    (setv canvasStrings (CanvasStrings.getInstance))
    (self.logUtil.putF "Danger Danger Danger: Should Not Be Called Except For Testing Input" self canvasStrings.PAINT)
    None)
  (defn getPlayerGameInput [self]
    (import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
    (return self.playerGameInput))
  (defn initInputProcessors [self]
    None)
  (defn processInput [self #^ AllBinaryLayerManager myManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.PlayerGameInput import PlayerGameInput
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.view.StaticViewPosition import StaticViewPosition

