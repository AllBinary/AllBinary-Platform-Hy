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
; package org.allbinary.game.ag.layer.pickup.points
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
(defclass [java_inherited_overloads] PointsLayer [AllBinaryLayer]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "points" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "points" (vars self))
      (setv self.points 0))
    None)
  (defn __init__ [self #^ int points]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.view.ViewPosition [ViewPosition])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING) (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) 0 0) (ViewPosition.getInstanceD)))
    (__class__._init_fields self)
    (setv self.points points)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn visit [self #^ ScoreableInterface scoreableInterface]
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (scoreableInterface.addPoints self.points)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.view.ViewPosition import ViewPosition

