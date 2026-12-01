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
; package org.allbinary.logic.visual.dhtml.html.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.visual.dhtml.html.input.HtmlValueInput [HtmlValueInput])
(defclass [java_inherited_overloads] HtmlLengthInput [HtmlValueInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "MAXLENGTH" None))
    (. (vars self) (setdefault "SIZE" None))
    (. (vars self) (setdefault "length" None))
    (. (vars self) (setdefault "size" None))
    None)
  (defn _init_fields [self]
    (setv self.MAXLENGTH "MAXLENGTH")
    (setv self.SIZE "SIZE")
    (when (not-in "length" (vars self))
      (setv self.length None))
    (when (not-in "size" (vars self))
      (setv self.size None))
    None)
  (defn __init__ [self before type_ name value after]
    (__class__._java_defaults self)
    (. (super) (__init__ before type_ name value after))
    (__class__._init_fields self)
    None)
  (defn setMaxLength [self length]
    (setv self.length (str length))
    (self.addAttribute self.MAXLENGTH self.length)
    None)
  (defn setSize [self size]
    (setv self.size (str size))
    (self.addAttribute self.MAXLENGTH self.size)
    None))


