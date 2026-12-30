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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameStrings []
  (setv #^ GameStrings instance None)
  (defn _init_fields [self]
    (setv self.PROCESS_TICK "processTick")
    (setv self.ON_GAME_INITIALIZED "onGameInitialized")
    (setv self.UPDATESURFACE "updateSurface")
    (setv self.ON_SET_DISPLAYABLE "onSetDisplayable")
    (setv self.UNPAUSE "unPause")
    (setv self.TOGGLE_MENU "toggleMenu")
    (setv self.SET_GAME_OVER "setGameOver")
    (setv self.GAME_STATE "Game State: ")
    (setv self.SET_GAME_STATE "setGameState")
    (setv self.STOP_GAME_CANVAS_RUNNABLE_INTERFACE "stopGameCanvasRunnableInterface")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameStrings.instance)))

(defn _GameStrings_instance []
  (return (GameStrings)))

(lazy_static GameStrings "instance" _GameStrings_instance)

