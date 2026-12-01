; 
; AllBinary Open License Version 1 
; Copyright (c) 2007 AllBinary 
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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.input.motion.button.BaseTouchInput [BaseTouchInput])
(defclass [java_inherited_overloads] TouchButtonsListBuilder [BaseTouchInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "baseTouchInputList" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.baseTouchInputList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn addList [self list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (self.baseTouchInputList.size))
    (setv baseTouchInput None)
    (for [index (range 0 size)]
      (setv baseTouchInput (self.baseTouchInputList.get index))
      (list_.addAllList (baseTouchInput.getList)))
    None)
  (defn add [self baseTouchInput]
    (self.baseTouchInputList.add baseTouchInput)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

