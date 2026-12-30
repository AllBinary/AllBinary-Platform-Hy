; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.lcdui.Canvas [Canvas])
;J2MEForJ2ME
(defclass [java_inherited_overloads] NullDisplayable [Canvas]
  (setv #^ NullDisplayable SINGLETON None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "baseGameStatistics" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.canvas.GameStatisticsFactory [GameStatisticsFactory])
    (setv self.baseGameStatistics (GameStatisticsFactory.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return NullDisplayable.SINGLETON))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.baseGameStatistics.nextRefresh)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.canvas.BaseGameStatistics import BaseGameStatistics
; from org.allbinary.canvas.GameStatisticsFactory import GameStatisticsFactory
(defn _NullDisplayable_SINGLETON []
  (return (NullDisplayable)))

(lazy_static NullDisplayable "SINGLETON" _NullDisplayable_SINGLETON)

