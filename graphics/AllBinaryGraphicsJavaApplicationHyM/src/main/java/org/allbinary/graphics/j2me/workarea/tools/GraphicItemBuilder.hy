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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GraphicItemBuilder []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ Node node]
    (import org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil [PointsDomUtil])
    (import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem [LinesGraphicItem])
    (import org.w3c.dom.Node [Node])
    (setv graphicItemName (node.getNodeName))
    (if (= (java_compare_to graphicItemName (. (PointsDomUtil.getInstance) LINES)) 0)
      (return (LinesGraphicItem node))
      (raise (Exception (+ "Graphic Item Does Not Exist: " (if (is-not graphicItemName None) graphicItemName "null")))))
    None))

; from org.w3c.dom.Node import Node

