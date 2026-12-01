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
; package org.allbinary.graphics.j2me.workarea.tools
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ToolFactory []
  (setv #^ ToolFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.selectedTool None)
    (setv self.tool None)
    (setv self.SELECTED_LABEL "Selected: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ToolFactory.instance))
  (defn setSelectedTool [self tool]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (try
      (. (StatusFactory.getInstance) (setStatus (+ self.SELECTED_LABEL tool)))
      (setv self.tool tool)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "setSelectionTool" e)))
    None)
  (defn getSelectedToolFactory [self]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory [GraphicItemFactory])
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (. (StatusFactory.getInstance) (setStatus (+ "Tool In Use: " self.tool)))
    (if (is-not self.tool None)
      (do
        (setv self.selectedTool (. (GraphicItemFactory.getInstance) (getInstance self.tool)))
        (self.logUtil.putF (+ "New Tool: " (str self.selectedTool)) self "getSelectedToolFactory")
        (return self.selectedTool))
      (return None))
    None))

; from org.allbinary.graphics.j2me.StatusFactory import StatusFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ToolFactory_instance []
  (return (ToolFactory)))

(lazy_static ToolFactory "instance" _ToolFactory_instance)

