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
; package org.allbinary.game.input.mapping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.mapping.InputMapping [InputMapping])
(defclass [java_inherited_overloads] InputToGameKeyMapping [InputMapping]
  (setv #^ object instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameKeyFactory" None))
    (. (vars self) (setdefault "mappedGameKeys" None))
    (. (vars self) (setdefault "platformToGameKeyMapping" None))
    (. (vars self) (setdefault "negativePlatformToGameKeyMapping" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (setv self.gameKeyFactory (GameKeyFactory.getInstance))
    (setv self.mappedGameKeys [self.gameKeyFactory.UP self.gameKeyFactory.DOWN self.gameKeyFactory.LEFT self.gameKeyFactory.RIGHT])
    (setv self.platformToGameKeyMapping (* [None] (. (InputFactory.getInstance) MAX)))
    (setv self.negativePlatformToGameKeyMapping (* [None] 0))
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= InputToGameKeyMapping.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv InputToGameKeyMapping.instance (InputToGameKeyMapping)))
    (return InputToGameKeyMapping.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.clear)
    None)
  (defn clear [self]
    (for [index (range (- (len self.platformToGameKeyMapping) 1) (- 0 1) (- 1))]
      (setv (get self.platformToGameKeyMapping index) self.gameKeyFactory.NONE))
    None)
  (defn removeAll [self]
    (java_super_call (super) "removeAll")
    (self.clear)
    None)
  (defn addMapping [self inputToGameKeyMapping]
    (import org.allbinary.game.input.Input [Input])
    (for [index (range (- (inputToGameKeyMapping.getMaxMappable) 1) (- 0 1) (- 1))]
      (setv input (inputToGameKeyMapping.getInstance index))
      (when (!= input self.gameKeyFactory.NONE)
        (self.addAll input (inputToGameKeyMapping.getMappedInput input))))
    None)
  (defn addAll [self input list_]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (for [index (range (- (list_.size) 1) (- 0 1) (- 1))]
      (setv mappedToInput (get list_.objectArray index))
      (self.add input mappedToInput))
    None)
  (defn add [self input mappedToInput]
    (import org.allbinary.game.input.Input [Input])
    (java_super_call (super) "add" input mappedToInput)
    (self.set input mappedToInput)
    None)
  (defn remove [self input mappedToInput]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (. (StringUtil.getInstance) (toString input))) (append " == ") (append (. (StringUtil.getInstance) (toString mappedToInput))))) self "InputToGameKeyMapping::remove")
    (java_super_call (super) "remove" input mappedToInput)
    (self.set input self.gameKeyFactory.NONE)
    None)
  (defn set [self input mappedToInput]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.Input [Input])
    (setv id (mappedToInput.getId))
    (when (and (>= id 0) (< id (len self.platformToGameKeyMapping)))
      (setv (get self.platformToGameKeyMapping id) input))
    None)
  (defn getMaxMappable [self]
    (return (len self.platformToGameKeyMapping)))
  (defn getReverseInstance [self id]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (BasicArrayListD))
    (setv inputFactory (InputFactory.getInstance))
    (for [index (range 0 (len self.platformToGameKeyMapping))]
      (when (= (. (get self.platformToGameKeyMapping index) (getId)) id)
        (setv input (inputFactory.getInstanceById index))
        (when (is-not input None)
          (list_.add input))))
    (return list_))
  (defn initGameKey [self canvas gameKey]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv key (canvas.getKeyCode (gameKey.getId)))
    (cond
      (and (< key 0) (< (- key) (len self.negativePlatformToGameKeyMapping)))
        (setv (get self.negativePlatformToGameKeyMapping (- key)) gameKey)
      (> key 0)
        (when (= (get self.platformToGameKeyMapping key) self.gameKeyFactory.NONE)
          (setv (get self.platformToGameKeyMapping key) gameKey))
      True
        (PreLogUtil.putOE (str (. (StringMaker) (append (str gameKey)) (append (. (CommonSeps.getInstance) COLON_SEP)) (appendint key))) self self.commonStrings.INIT (Exception)))
    None)
  (defn getSmallestCanvasGameKeyCode [self canvas]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (setv nextKey 0)
    (setv smallestKey 0)
    (setv index (len self.mappedGameKeys))
    (while (>= (setx index (- index 1)) 0)
      (setv nextKey (canvas.getKeyCode (. (get self.mappedGameKeys index) (getId))))
      (when (< nextKey smallestKey)
        (setv smallestKey nextKey)))
    (return smallestKey))
  (defn init [self canvas]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameKey [GameKey])
    (try
      (setv negativePlatformToGameKeyMapping (* [None] 0))
      (setv smallestKey (self.getSmallestCanvasGameKeyCode canvas))
      (when (< smallestKey 0)
        (-= smallestKey 1)
        (when (< smallestKey (- 256))
          (setv smallestKey (- 256)))
        (setv negativePlatformToGameKeyMapping (* [None] (- smallestKey)))
        (setv index (len negativePlatformToGameKeyMapping))
        (while (>= (setx index (- index 1)) 0)
          (setv (get negativePlatformToGameKeyMapping index) self.gameKeyFactory.NONE))
        (setv self.negativePlatformToGameKeyMapping negativePlatformToGameKeyMapping))
      (setv index (len self.mappedGameKeys))
      (while (>= (setx index (- index 1)) 0)
        (self.initGameKey canvas (get self.mappedGameKeys index)))
      (except [t BaseException]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT t)))
    None)
  (defn getInstanceForCanvas [self canvas id]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameKey [GameKey])
    (cond
      (and (>= id 0) (< id (len self.platformToGameKeyMapping)))
        (return (get self.platformToGameKeyMapping id))
      (and (< id 0) (< (- id) (len self.negativePlatformToGameKeyMapping)))
        (return (get self.negativePlatformToGameKeyMapping (- id)))
      True
        (return self.gameKeyFactory.NONE))
    None)
  (defn getInstance [self id]
    (import org.allbinary.game.input.GameKey [GameKey])
    (cond
      (and (>= id 0) (< id (len self.platformToGameKeyMapping)))
        (return (get self.platformToGameKeyMapping id))
      (and (< id 0) (< (- id) (len self.negativePlatformToGameKeyMapping)))
        (return (get self.negativePlatformToGameKeyMapping (- id)))
      True
        (return self.gameKeyFactory.NONE))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _InputToGameKeyMapping_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static InputToGameKeyMapping "instance" _InputToGameKeyMapping_instance)

