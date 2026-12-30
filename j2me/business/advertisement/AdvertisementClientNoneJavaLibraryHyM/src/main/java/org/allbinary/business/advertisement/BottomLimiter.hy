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
; package org.allbinary.business.advertisement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BottomLimiter []
  (setv #^ BottomLimiter instance None)
  (defn _init_fields [self]
    (when (not-in "bottom" (vars self))
      (setv self.bottom 0))
    (when (not-in "deltaY" (vars self))
      (setv self.deltaY 0))
    (when (not-in "lower" (vars self))
      (setv self.lower 0))
    (when (not-in "higher" (vars self))
      (setv self.higher 0))
    None)
  (defn [staticmethod] getInstance []
    (return BottomLimiter.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ int lower #^ int higher]
    (setv self.lower lower)
    (setv self.higher higher)
    None)
  (defn update [self]
    (import org.allbinary.business.advertisement.GameAdStateFactory [GameAdStateFactory])
    (import org.allbinary.game.GameAdState [GameAdState])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv gameAdState (. (GameAdStateFactory.getInstance) (getCurrentInstance)))
    (if (java_predicate gameAdState "isShowingAt")
      (setv self.deltaY self.higher)
      (setv self.deltaY self.lower))
    (setv self.bottom (- (displayInfo.getLastHeight) self.deltaY))
    None)
  (defn getDeltaY [self]
    (return self.deltaY))
  (defn getBottom [self]
    (return self.bottom)))

; from org.allbinary.game.GameAdState import GameAdState
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
(defn _BottomLimiter_instance []
  (return (BottomLimiter)))

(lazy_static BottomLimiter "instance" _BottomLimiter_instance)

