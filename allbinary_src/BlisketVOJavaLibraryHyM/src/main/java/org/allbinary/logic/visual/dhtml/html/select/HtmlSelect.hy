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
; package org.allbinary.logic.visual.dhtml.html.select
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.logic.visual.dhtml.html.HtmlTag [HtmlTag])
(defclass [java_inherited_overloads] HtmlSelect [HtmlTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "END" None))
    (. (vars self) (setdefault "STARTSELECT" None))
    (. (vars self) (setdefault "ENDSELECT" None))
    (. (vars self) (setdefault "SIZE" None))
    (. (vars self) (setdefault "NAME" None))
    (. (vars self) (setdefault "STARTOPTION" None))
    (. (vars self) (setdefault "SELETED" None))
    (. (vars self) (setdefault "ENDOPTION" None))
    (. (vars self) (setdefault "before" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "after" None))
    (. (vars self) (setdefault "size" None))
    (. (vars self) (setdefault "selected" None))
    (. (vars self) (setdefault "options" None))
    (. (vars self) (setdefault "multiple" None))
    (. (vars self) (setdefault "isMultipleSelect" False))
    None)
  (defn _init_fields [self]
    (setv self.END ">")
    (setv self.STARTSELECT "<SELECT ")
    (setv self.ENDSELECT "</SELECT>")
    (setv self.SIZE "SIZE=\"")
    (setv self.NAME "NAME=\"")
    (setv self.STARTOPTION "<OPTION")
    (setv self.SELETED "SELECTED")
    (setv self.ENDOPTION "</OPTION>")
    (when (not-in "before" (vars self))
      (setv self.before None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "after" (vars self))
      (setv self.after None))
    (when (not-in "size" (vars self))
      (setv self.size None))
    (when (not-in "selected" (vars self))
      (setv self.selected None))
    (when (not-in "options" (vars self))
      (setv self.options None))
    (setv self.multiple "multiple")
    (setv self.isMultipleSelect False)
    None)
  (defn __init__ [self before size name after]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.before before)
    (setv self.size size)
    (setv self.name name)
    (setv self.after after)
    (setv self.options (BasicArrayListD))
    None)
  (defn addOption [self key]
    (self.options.add key)
    None)
  (defn addOptions [self fileName]
    (import org.allbinary.logic.io.LineReader [LineReader])
    (try
      (setv lineReader (LineReader fileName))
      (while (java_predicate lineReader "hasNext")
        (setv option (lineReader.next))
        (self.addOption option))
      (except [e Exception]
        (self.addOption "Error")))
    None)
  (defn setSelected [self selected]
    (setv self.selected selected)
    None)
  (defn isMultiple [self]
    (return self.isMultipleSelect))
  (defn setMultiple [self value]
    (setv self.isMultipleSelect value)
    None)
  (defn getOptions [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv result stringUtil.EMPTY_STRING)
    (setv optionsArray (self.options.toArray))
    (setv optionsSize (len optionsArray))
    (for [i (range 0 optionsSize)]
      (setv value (get optionsArray i))
      (when (and (is-not value None) (!= (value.compareTo stringUtil.EMPTY_STRING) 0))
        (+= result (str self.STARTOPTION))
        (+= result (str self.END))
        (+= result (str value))
        (+= result (str self.ENDOPTION))))
    (return result))
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv result stringUtil.EMPTY_STRING)
    (setv attributeKeys (. (self.otherAttributes.keySet) (toArray)))
    (setv attributeSize (len attributeKeys))
    (setv result self.before)
    (+= result (str self.STARTSELECT))
    (+= result (str self.NAME))
    (+= result (str self.name))
    (+= result "\" ")
    (+= result (str self.SIZE))
    (+= result (str self.size))
    (+= result "\" ")
    (for [i (range 0 attributeSize)]
      (setv key (get attributeKeys i))
      (setv value (self.otherAttributes.get key))
      (when (and (is-not value None) (!= (value.compareTo stringUtil.EMPTY_STRING) 0))
        (+= result (str key))
        (+= result "=\"")
        (+= result (str value))
        (+= result "\" ")))
    (when (java_predicate self "isMultiple")
      (+= result (+ " " self.multiple " ")))
    (+= result (str self.END))
    (+= result (str (self.getOptions)))
    (+= result (str self.ENDSELECT))
    (+= result (str self.after))
    (return result))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.io.LineReader import LineReader
; from org.allbinary.logic.string.StringUtil import StringUtil

