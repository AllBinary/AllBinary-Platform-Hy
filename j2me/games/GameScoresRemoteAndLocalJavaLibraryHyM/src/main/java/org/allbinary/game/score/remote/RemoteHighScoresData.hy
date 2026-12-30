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
; package org.allbinary.game.score.remote
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RemoteHighScoresData []
  (setv #^ RemoteHighScoresData SINGLETON None)
  (defn _init_fields [self]
    (setv self.HIGH_SCORES "HIGH_SCORES")
    (setv self.CUSTOMER_USER_NAME "CUSTOMER_USER_NAME")
    (setv self.DISPLAY_NAME "DISPLAY_NAME")
    (setv self.SCORE "SCORE")
    (setv self.GAME_INFO "GAME_INFO")
    (setv self.GAME_CONFIGURATION "GAME_CONFIGURATION")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RemoteHighScoresData.SINGLETON)))

(defn _RemoteHighScoresData_SINGLETON []
  (return (RemoteHighScoresData)))

(lazy_static RemoteHighScoresData "SINGLETON" _RemoteHighScoresData_SINGLETON)

