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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.visitor.Visitor [Visitor])
(defclass [java_inherited_overloads] ThrustAIVisitor [Visitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "TRUE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.TRUE (. (BooleanFactory.getInstance) TRUE))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn visit [self #^ object anyType]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.ai.BasicAI [BasicAI])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv basicAI anyType)
      (basicAI.processKeyAI Canvas.UP)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.VISIT e)))
    (return self.TRUE)))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.ai.BasicAI import BasicAI
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.string.CommonStrings import CommonStrings

