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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(defclass [java_inherited_overloads] GameInputProcessorComposite [PlayerGameInput]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "gameInputProcessorInterface" None))
    (. (vars self) (setdefault "NAME_LABEL" None))
    None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "gameInputProcessorInterface" (vars self))
      (setv self.gameInputProcessorInterface None))
    (setv self.NAME_LABEL " GameInputProcessorInterface: ")
    None)
  (defn __init__ [self name gameInputProcessorInterface]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__ (BasicArrayListD) (BasicArrayListD) (- 1)))
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.gameInputProcessorInterface gameInputProcessorInterface)
    None)
  (defn update [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_update_unlocked") (__get__ self __class__)))))
    None)
  (defn _update_unlocked [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv list_ (self.getGameKeyEventList))
      (self.gameInputProcessorInterface.onInput list_)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append (java_super_call (super) "toString")) (append self.NAME_LABEL) (append self.name)))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

