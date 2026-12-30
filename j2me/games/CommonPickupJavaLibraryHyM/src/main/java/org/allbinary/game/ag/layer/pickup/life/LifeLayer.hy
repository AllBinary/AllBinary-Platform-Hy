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
; package org.allbinary.game.ag.layer.pickup.life
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.ag.life.LifeVisitorInterface [LifeVisitorInterface])
(import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
(defclass [java_inherited_overloads] LifeLayer [#* (java_bases AllBinaryLayer LifeVisitorInterface)]
  (defn __init__ [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.view.ViewPosition [ViewPosition])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING) (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) 0 0) (ViewPosition.getInstanceD)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn visit [self #^ Life lifeInterface]
    (import org.allbinary.game.ag.life.Life [Life])
    (lifeInterface.add (- (% (+ (int 1) 32768) 65536) 32768))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.ag.life.Life import Life
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.view.ViewPosition import ViewPosition

