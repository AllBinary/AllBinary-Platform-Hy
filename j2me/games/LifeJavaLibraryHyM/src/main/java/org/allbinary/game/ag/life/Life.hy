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
; package org.allbinary.game.ag.life
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.ag.life.LifeInterface [LifeInterface])
(defclass Life [LifeInterface]
  (setv #^ Life NO_LIFE None)
  (defn _init_fields [self]
    (when (not-in "lives" (vars self))
      (setv self.lives 0))
    (when (not-in "startLives" (vars self))
      (setv self.startLives 0))
    (when (not-in "maxlives" (vars self))
      (setv self.maxlives 0))
    None)
  (defn [staticmethod] createLife []
    (try
      (return (Life (- (% (+ (int 0) 32768) 65536) 32768) (- (% (+ (int 0) 32768) 65536) 32768)))
      (except [e Exception]
        (raise (RuntimeError))))
    None)
  (defn __init__ [self #^ int lives #^ int maxlives]
    (__class__._init_fields self)
    (setv self.maxlives maxlives)
    (when (> lives self.maxlives)
      (raise (Exception "To Many Lives")))
    (setv self.lives lives)
    (setv self.startLives lives)
    None)
  (defn get [self]
    (return self.lives))
  (defn set [self #^ int lives]
    (setv self.lives lives)
    None)
  (defn reset [self]
    (setv self.lives self.startLives)
    None)
  (defn add [self #^ int lives]
    (when (not (self.reachedLimit))
      (if (<= (+ self.lives lives) (self.getMaxlives))
        (setv self.lives (- (% (+ (int (+ self.lives lives)) 32768) 65536) 32768))
        (setv self.lives (self.getMaxlives))))
    None)
  (defn isAlive [self]
    (if (<= self.lives 0)
      (return False)
      (return True))
    None)
  (defn getMaxlives [self]
    (return self.maxlives))
  (defn reachedLimit [self]
    (if (or (> self.lives self.maxlives) (< self.lives 0))
      (return True)
      (return False))
    None)
  (defn deaths [self #^ int lives]
    (when (not (self.reachedLimit))
      (if (>= (- self.lives lives) 0)
        (setv self.lives (- (% (+ (int (- self.lives lives)) 32768) 65536) 32768))
        (setv self.lives 0)))
    None)
  (defn getStartLives [self]
    (return self.startLives))
  (defn setStartLives [self #^ int startLives]
    (setv self.startLives startLives)
    None))

(defn _Life_NO_LIFE []
  (return (Life.createLife)))

(lazy_static Life "NO_LIFE" _Life_NO_LIFE)

