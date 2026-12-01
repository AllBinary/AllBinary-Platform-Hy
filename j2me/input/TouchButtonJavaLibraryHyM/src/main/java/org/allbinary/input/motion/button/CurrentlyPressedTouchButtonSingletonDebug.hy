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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton [CurrentlyPressedTouchButtonSingleton])
(defclass [java_inherited_overloads] CurrentlyPressedTouchButtonSingletonDebug [CurrentlyPressedTouchButtonSingleton]
  (setv #^ CurrentlyPressedTouchButtonSingletonDebug instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "string" None))
    (. (vars self) (setdefault "listString" None))
    (. (vars self) (setdefault "appendText" None))
    (. (vars self) (setdefault "PRESSED_AND_FIRED" None))
    (. (vars self) (setdefault "PRESSED_AND_NOT_FIRED" None))
    (. (vars self) (setdefault "ASSOCIATED_RELEASED_AND_FIRED" None))
    (. (vars self) (setdefault "RELEASED_AND_FIRED" None))
    (. (vars self) (setdefault "RELEASED_AND_FIRED_2" None))
    (. (vars self) (setdefault "RELEASED_AND_NOT_FIRED" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.string (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.listString (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.appendText (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.PRESSED_AND_FIRED "pressed & fired")
    (setv self.PRESSED_AND_NOT_FIRED "pressed in button but not fired")
    (setv self.ASSOCIATED_RELEASED_AND_FIRED "assoc. rel & fired")
    (setv self.RELEASED_AND_FIRED "rel & fired 1")
    (setv self.RELEASED_AND_FIRED_2 "rel & fired 2")
    (setv self.RELEASED_AND_NOT_FIRED "rel & not fired")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CurrentlyPressedTouchButtonSingletonDebug.instanceC))
  (defn appendTouchButtonInput [self append touchButtonInput]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (str touchButtonInput))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append append)
    (setv self.appendText (str stringBuffer))
    (setv self.string (str (. (StringMaker) (append self.listString) (append self.appendText))))
    None)
  (defn append [self append]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.appendText (str (. (StringMaker) (append self.appendText) (append append))))
    (setv self.string (str (. (StringMaker) (append self.listString) (append self.appendText))))
    None)
  (defn clearLog [self x y]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.appendText (str (. (StringMaker) (append (GPoint.toStringStatic x y 0)) (append (. (CommonSeps.getInstance) SPACE)))))
    (setv self.string (str (. (StringMaker) (append self.listString) (append self.appendText))))
    None)
  (defn releaseAndNotFired [self]
    (self.append self.RELEASED_AND_NOT_FIRED)
    None)
  (defn releaseAndFired [self touchButtonInput]
    (self.appendTouchButtonInput self.RELEASED_AND_FIRED touchButtonInput)
    None)
  (defn releaseAndFired2 [self touchButtonInput]
    (self.appendTouchButtonInput self.RELEASED_AND_FIRED_2 touchButtonInput)
    None)
  (defn releaseAndFiredAssociated [self touchButtonInput]
    (self.appendTouchButtonInput self.ASSOCIATED_RELEASED_AND_FIRED touchButtonInput)
    None)
  (defn pressedAndFired [self touchButtonInput]
    (self.appendTouchButtonInput self.PRESSED_AND_FIRED touchButtonInput)
    None)
  (defn pressedAndNotFired [self touchButtonInput]
    (self.appendTouchButtonInput self.PRESSED_AND_NOT_FIRED touchButtonInput)
    None)
  (defn removeAt [self index]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv touchButtonInput (java_super_call (super) "removeAt" index))
    (setv self.listString (str self.list_))
    (setv self.string (str (. (StringMaker) (append self.listString) (append self.appendText))))
    (return touchButtonInput))
  (defn remove [self touchButtonInput]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv isRemoved (java_super_call (super) "remove" touchButtonInput))
    (setv self.listString (str self.list_))
    (setv self.string (str (. (StringMaker) (append self.listString) (append self.appendText))))
    (return isRemoved))
  (defn add [self touchButtonInput]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (java_super_call (super) "add" touchButtonInput)
    (setv self.listString (str self.list_))
    (setv self.string (str (. (StringMaker) (append self.listString) (append self.appendText))))
    None)
  (defn toString [self]
    (return self.string))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _CurrentlyPressedTouchButtonSingletonDebug_instanceC []
  (return (CurrentlyPressedTouchButtonSingletonDebug)))

(lazy_static CurrentlyPressedTouchButtonSingletonDebug "instanceC" _CurrentlyPressedTouchButtonSingletonDebug_instanceC)

