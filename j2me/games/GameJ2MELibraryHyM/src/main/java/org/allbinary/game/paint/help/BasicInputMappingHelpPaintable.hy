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
; package org.allbinary.game.paint.help
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.paint.help.HelpPaintable [HelpPaintable])
(defclass [java_inherited_overloads] BasicInputMappingHelpPaintable [HelpPaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameInputMappingArray" None))
    (. (vars self) (setdefault "NONE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (when (not-in "gameInputMappingArray" (vars self))
      (setv self.gameInputMappingArray None))
    (setv self.NONE (. (GameKeyFactory.getInstance) NONE))
    None)
  (defn __init__ [self gameInputMappingArray basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.mapping.GameInputMapping [GameInputMapping])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (. (super) (__init__ "Help Screen" (. (BasicColorFactory.getInstance) BLACK) basicColor))
    (__class__._init_fields self)
    (setv self.gameInputMappingArray gameInputMappingArray)
    (self.update self.NONE self.NONE)
    None)
  (defn update [self selectedGameKey selectedInput]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.input.mapping.GameInputMapping [GameInputMapping])
    (import org.allbinary.game.input.mapping.PersistentInputMapping [PersistentInputMapping])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv gameKeyMapping (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance)))
    (setv EQUAL " = ")
    (setv stringMaker (StringMaker))
    (setv size (len self.gameInputMappingArray))
    (setv keyInfo (* [None] size))
    (setv gameInputMapping None)
    (setv gameKey None)
    (setv list_ None)
    (for [index (range 0 size)]
      (setv gameInputMapping (get self.gameInputMappingArray index))
      (setv gameKey (gameInputMapping.getGameKey))
      (setv list_ (. (gameKeyMapping.getInputMapping) (getMappedInput gameKey)))
      (stringMaker.delete 0 (stringMaker.length))
      (setv (get keyInfo index) (str (. (stringMaker.append (gameInputMapping.getName)) (append EQUAL) (append (self.get list_))))))
    (java_super_call (super) "setInputInfoP" keyInfo)
    None)
  (defn get [self keyList]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv commonSeps (CommonSeps.getInstance))
    (setv stringBuffer (StringMaker))
    (setv AND "and ")
    (setv key None)
    (setv size (keyList.size))
    (for [index (range 0 size)]
      (setv key (get keyList.objectArray index))
      (stringBuffer.append (key.getName))
      (when (< (+ index 1) (keyList.size))
        (if (= (keyList.size) 2)
          (. (stringBuffer.append commonSeps.SPACE) (append AND))
          (if (= (+ index 2) (keyList.size))
            (do
              (stringBuffer.append commonSeps.COMMA_SEP)
              (stringBuffer.append AND))
            (stringBuffer.append commonSeps.COMMA_SEP)))))
    (return (str stringBuffer))))

; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.mapping.GameInputMapping import GameInputMapping
; from org.allbinary.game.input.mapping.PersistentInputMapping import PersistentInputMapping
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList

