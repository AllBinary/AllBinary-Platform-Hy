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
; package org.allbinary.graphics.j2me
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass [java_inherited_overloads] GraphicsException [Exception]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "guiLog" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.GuiLog [GuiLog])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.guiLog (GuiLog.getInstance))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 3)
      (__class__.__jconstructor3 self #* args))
    None)
  (defn __jconstructor3 [self #* args]
    (if (and True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (__class__._constructor3_2 self #* args)
      (__class__._constructor3_1 self #* args))
    None)
  (defn _constructor3_1 [self #^ str msg #^ object obj #^ str method]
    (__class__._java_defaults self)
    (. (super) (__init__ msg))
    (__class__._init_fields self)
    (try
      (self.guiLog.showDialog msg)
      (self.logUtil.put msg obj method self)
      (except [e Exception]
        None))
    None)
  (defn _constructor3_2 [self #^ str msg #^ str className #^ str method]
    (__class__._java_defaults self)
    (. (super) (__init__ msg))
    (__class__._init_fields self)
    (try
      (self.guiLog.showDialog msg)
      (self.logUtil.put msg className method self)
      (except [e Exception]
        None))
    None))

; from org.allbinary.logic.communication.log.GuiLog import GuiLog
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

