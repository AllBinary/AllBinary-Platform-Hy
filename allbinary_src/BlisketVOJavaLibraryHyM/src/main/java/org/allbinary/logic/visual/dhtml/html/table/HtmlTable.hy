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
(defclass [java_inherited_overloads] HtmlTable [HtmlTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "END" None))
    (. (vars self) (setdefault "START" None))
    (. (vars self) (setdefault "ENDTAG" None))
    (. (vars self) (setdefault "CLASS" None))
    (. (vars self) (setdefault "DIRECTION" None))
    (. (vars self) (setdefault "ID" None))
    (. (vars self) (setdefault "LANG" None))
    (. (vars self) (setdefault "UNITS" None))
    (. (vars self) (setdefault "BORDER" None))
    (. (vars self) (setdefault "CELLPADDING" None))
    (. (vars self) (setdefault "CELLSPACING" None))
    (. (vars self) (setdefault "COLS" None))
    (. (vars self) (setdefault "FLOAT" None))
    (. (vars self) (setdefault "FRAME" None))
    (. (vars self) (setdefault "RULES" None))
    (. (vars self) (setdefault "STYLE" None))
    (. (vars self) (setdefault "BORDERCOLLAPSE" None))
    (. (vars self) (setdefault "numberOfColumns" 0))
    (. (vars self) (setdefault "before" None))
    (. (vars self) (setdefault "border" None))
    (. (vars self) (setdefault "cellpadding" None))
    (. (vars self) (setdefault "cellspacing" None))
    (. (vars self) (setdefault "style" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "after" None))
    (. (vars self) (setdefault "htmlRowsVector" None))
    None)
  (defn _init_fields [self]
    (setv self.END ">")
    (setv self.START "<table ")
    (setv self.ENDTAG "</table>")
    (setv self.CLASS "class")
    (setv self.DIRECTION "dir")
    (setv self.ID "id")
    (setv self.LANG "lang")
    (setv self.UNITS "units")
    (setv self.BORDER "border")
    (setv self.CELLPADDING "cellpadding")
    (setv self.CELLSPACING "cellspacing")
    (setv self.COLS "cols")
    (setv self.FLOAT "float")
    (setv self.FRAME "frame")
    (setv self.RULES "rules")
    (setv self.STYLE "style")
    (setv self.BORDERCOLLAPSE "border-collapse: collapse")
    (setv self.numberOfColumns 0)
    (when (not-in "before" (vars self))
      (setv self.before None))
    (when (not-in "border" (vars self))
      (setv self.border None))
    (when (not-in "cellpadding" (vars self))
      (setv self.cellpadding None))
    (when (not-in "cellspacing" (vars self))
      (setv self.cellspacing None))
    (when (not-in "style" (vars self))
      (setv self.style None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "after" (vars self))
      (setv self.after None))
    (when (not-in "htmlRowsVector" (vars self))
      (setv self.htmlRowsVector None))
    None)
  (defn __init__ [self before cellpadding cellspacing after]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.before before)
    (setv self.cellpadding cellpadding)
    (setv self.cellspacing cellspacing)
    (setv self.after after)
    (setv self.htmlRowsVector (BasicArrayListD))
    (self.addAttribute self.BORDER (. (CommonPhoneStrings.getInstance) ZERO))
    (self.addAttribute self.CELLPADDING self.cellpadding)
    (self.addAttribute self.CELLSPACING self.cellspacing)
    (self.addAttribute self.STYLE self.BORDERCOLLAPSE)
    None)
  (defn addRow [self htmlRow]
    (when (< self.numberOfColumns (htmlRow.getNumberOfColumns))
      (setv self.numberOfColumns (htmlRow.getNumberOfColumns)))
    (self.htmlRowsVector.add htmlRow)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv result stringUtil.EMPTY_STRING)
    (setv attributeKeys (. (self.otherAttributes.keySet) (toArray)))
    (setv result self.before)
    (+= result (str self.START))
    (+= result " ")
    (for [i (range 0 (len attributeKeys))]
      (setv key (get attributeKeys i))
      (setv value (self.otherAttributes.get key))
      (when (and (is-not value None) (!= (- (> value stringUtil.EMPTY_STRING) (< value stringUtil.EMPTY_STRING)) 0))
        (+= result (str key))
        (+= result "=\"")
        (+= result (str value))
        (+= result "\" ")))
    (+= result (str self.END))
    (setv size (self.htmlRowsVector.size))
    (for [i (range 0 size)]
      (+= result (str (str (self.htmlRowsVector.get i))))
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
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings

