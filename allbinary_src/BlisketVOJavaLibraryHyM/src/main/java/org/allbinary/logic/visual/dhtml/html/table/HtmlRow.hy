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
; package org.allbinary.logic.visual.dhtml.html.table
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.visual.dhtml.html.HtmlTag [HtmlTag])
(defclass [java_inherited_overloads] HtmlRow [HtmlTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "END" None))
    (. (vars self) (setdefault "START" None))
    (. (vars self) (setdefault "ENDTAG" None))
    (. (vars self) (setdefault "numberOfColumns" 0))
    (. (vars self) (setdefault "before" None))
    (. (vars self) (setdefault "after" None))
    (. (vars self) (setdefault "htmlCellsVector" None))
    None)
  (defn _init_fields [self]
    (setv self.END ">")
    (setv self.START "<tr ")
    (setv self.ENDTAG "</tr>")
    (setv self.numberOfColumns 0)
    (when (not-in "before" (vars self))
      (setv self.before None))
    (when (not-in "after" (vars self))
      (setv self.after None))
    (when (not-in "htmlCellsVector" (vars self))
      (setv self.htmlCellsVector None))
    None)
  (defn __init__ [self before after]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.before (str before))
    (setv self.after (str after))
    (setv self.htmlCellsVector (BasicArrayListD))
    None)
  (defn addCell [self htmlCell]
    (self.htmlCellsVector.add htmlCell)
    (+= self.numberOfColumns 1)
    None)
  (defn getNumberOfColumns [self]
    (return self.numberOfColumns))
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv result stringUtil.EMPTY_STRING)
    (setv attributeKeys (. (self.otherAttributes.keySet) (toArray)))
    (setv attributeSize (len attributeKeys))
    (setv cellSize (self.htmlCellsVector.size))
    (setv result self.before)
    (+= result (str self.START))
    (+= result " ")
    (for [i (range 0 attributeSize)]
      (setv key (get attributeKeys i))
      (setv value (self.otherAttributes.get key))
      (when (and (is-not value None) (!= (- (> value stringUtil.EMPTY_STRING) (< value stringUtil.EMPTY_STRING)) 0))
        (+= result (str key))
        (+= result "=\"")
        (+= result (str value))
        (+= result "\" ")))
    (+= result (str self.END))
    (for [i (range 0 cellSize)]
      (+= result (str (str (self.htmlCellsVector.get i))))
      (+= result " "))
    (+= result (str self.ENDTAG))
    (+= result (str self.after))
    (return result))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil

