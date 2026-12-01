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
(import org.allbinary.logic.visual.dhtml.html.HtmlTag [HtmlTag])
(defclass [java_inherited_overloads] HtmlInput [HtmlTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "END" None))
    (. (vars self) (setdefault "STARTINPUT" None))
    (. (vars self) (setdefault "ENDINPUT" None))
    (. (vars self) (setdefault "TYPE" None))
    (. (vars self) (setdefault "NAME" None))
    (. (vars self) (setdefault "before" None))
    (. (vars self) (setdefault "type_" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "after" None))
    None)
  (defn _init_fields [self]
    (setv self.END ">")
    (setv self.STARTINPUT "<INPUT ")
    (setv self.ENDINPUT "</INPUT>")
    (setv self.TYPE "TYPE=\"")
    (setv self.NAME "NAME=\"")
    (when (not-in "before" (vars self))
      (setv self.before None))
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "after" (vars self))
      (setv self.after None))
    None)
  (defn __init__ [self before type_ name after]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.before before)
    (setv self.type_ type_)
    (setv self.name name)
    (setv self.after after)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv result stringUtil.EMPTY_STRING)
    (setv attributeKeys (. (self.otherAttributes.keySet) (toArray)))
    (setv attributeSize (len attributeKeys))
    (setv result self.before)
    (+= result (str self.STARTINPUT))
    (+= result (str self.TYPE))
    (+= result (str self.type_))
    (+= result "\" ")
    (+= result (str self.NAME))
    (+= result (str self.name))
    (+= result "\" ")
    (for [i (range 0 attributeSize)]
      (setv key (get attributeKeys i))
      (setv value (self.otherAttributes.get key))
      (when (and (is-not value None) (!= (- (> value stringUtil.EMPTY_STRING) (< value stringUtil.EMPTY_STRING)) 0))
        (+= result (str key))
        (+= result "=\"")
        (+= result (str value))
        (+= result "\" ")))
    (+= result (str self.END))
    (+= result (str self.ENDINPUT))
    (+= result (str self.after))
    (return result))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringUtil import StringUtil

