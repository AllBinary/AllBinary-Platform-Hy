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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameInputStrings []
  (setv #^ GameInputStrings instance None)
  (defn _init_fields [self]
    (setv self.PROCESS_INPUT "processInput")
    (setv self.KEY_PRESSED "keyPressed")
    (setv self.KEY_RELEASED "keyReleased")
    (setv self.KEY_REPEATED "keyRepeated")
    (setv self.ON_PRESS_GAME_KEY "onPressGameKeyEvent")
    (setv self.ON_DOWN_GAME_KEY "onDownGameKeyEvent")
    (setv self.ON_UP_GAME_KEY "onUpGameKeyEvent")
    (setv self.NO_KEY "Key Code Not Mapped For Game: ")
    (setv self.ADD_KEY_EVENT "addGameKeyEvent")
    (setv self.REMOVE_KEY_EVENT "removeGameKeyEvent")
    (setv self.STRAFE_LEFT "strafeLeft")
    (setv self.STRAFE_RIGHT "strafeRight")
    (setv self.PROCESS_MOTION_INPUT "processMotionInput")
    (setv self.UDPATE_CURRENT_TOUCH_INPUT_FACTORY "updateCurrentTouchInputFactory")
    (setv self.ENABLE_PLAYER_GAME_INPUTS "Enabling PlayerGameInputs: ")
    (setv self.ENABLE_PLAYER_GAME_INPUT "Enabling PlayerGameInput: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameInputStrings.instance)))

(defn _GameInputStrings_instance []
  (return (GameInputStrings)))

(lazy_static GameInputStrings "instance" _GameInputStrings_instance)

