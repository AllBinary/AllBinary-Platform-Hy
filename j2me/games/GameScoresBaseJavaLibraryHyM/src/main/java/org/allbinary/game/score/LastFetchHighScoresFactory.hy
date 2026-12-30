; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(defclass LastFetchHighScoresFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (setv self.highScoresArray (. (NoHighScoresFactory.getInstance) NO_HIGH_SCORES))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is LastFetchHighScoresFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv LastFetchHighScoresFactory.instance (LastFetchHighScoresFactory)))
    (return LastFetchHighScoresFactory.instance)))

; from org.allbinary.logic.NullUtil import NullUtil
(import org.allbinary.game.score.NoHighScoresFactory [NoHighScoresFactory])
(defn _LastFetchHighScoresFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static LastFetchHighScoresFactory "instance" _LastFetchHighScoresFactory_instance)

