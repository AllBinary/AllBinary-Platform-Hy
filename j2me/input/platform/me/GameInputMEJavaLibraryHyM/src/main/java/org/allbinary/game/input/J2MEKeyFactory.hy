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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass J2MEKeyFactory []
  (setv #^ J2MEKeyFactory instance None)
  (defn _init_fields [self]
    (setv self.gameKeyFactory (GameKeyFactory.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return J2MEKeyFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (setv gameKeyArray [self.gameKeyFactory.DOWN self.gameKeyFactory.FIRE self.gameKeyFactory.GAME_A self.gameKeyFactory.GAME_B self.gameKeyFactory.GAME_C self.gameKeyFactory.GAME_D self.gameKeyFactory.KEY_NUM0 self.gameKeyFactory.KEY_NUM1 self.gameKeyFactory.KEY_NUM2 self.gameKeyFactory.KEY_NUM3 self.gameKeyFactory.KEY_NUM4 self.gameKeyFactory.KEY_NUM5 self.gameKeyFactory.KEY_NUM6 self.gameKeyFactory.KEY_NUM7 self.gameKeyFactory.KEY_NUM8 self.gameKeyFactory.KEY_NUM9 self.gameKeyFactory.KEY_POUND self.gameKeyFactory.KEY_STAR self.gameKeyFactory.LEFT self.gameKeyFactory.LEVEL_DOWN self.gameKeyFactory.LEVEL_UP self.gameKeyFactory.NONE self.gameKeyFactory.RIGHT self.gameKeyFactory.UP])
    (setv inputFactory (InputFactory.getInstance))
    (setv index (len gameKeyArray))
    (while (>= (setx index (- index 1)) 0)
      (inputFactory.add (. (get gameKeyArray index) (getId)) (get gameKeyArray index)))
    None)
  (defn isSubmission [self input]
    (when (= input self.gameKeyFactory.FIRE)
      (return True))
    (return False))
  (defn isDelete [self input]
    (when (= input self.gameKeyFactory.GAME_D)
      (return True))
    (return False))
  (defn isBackSpace [self input]
    (return False))
  (defn isUp [self input]
    (when (= input self.gameKeyFactory.UP)
      (return True))
    (return False))
  (defn isDown [self input]
    (when (= input self.gameKeyFactory.DOWN)
      (return True))
    (return False))
  (defn isLeft [self input]
    (when (= input self.gameKeyFactory.LEFT)
      (return True))
    (return False))
  (defn isRight [self input]
    (when (= input self.gameKeyFactory.RIGHT)
      (return True))
    (return False))
  (defn isEnter [self input]
    (when (= input self.gameKeyFactory.FIRE)
      (return True))
    (return False)))

(import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
(defn _J2MEKeyFactory_instance []
  (return (J2MEKeyFactory)))

(lazy_static J2MEKeyFactory "instance" _J2MEKeyFactory_instance)

