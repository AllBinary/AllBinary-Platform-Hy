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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GraphicItemFactory []
  (setv #^ GraphicItemFactory instance None)
  (defn _init_fields [self]
    (when (not-in "graphicItems" (vars self))
      (setv self.graphicItems None))
    (setv self.DEFAULT (SelectionToolFactory))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return GraphicItemFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem [LinesGraphicItem])
    (import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItemFactory [LinesGraphicItemFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.graphicItems (. (StdUtil.getInstance) (createHashMap)))
    (self.graphicItems.put (LinesGraphicItem.getStaticName) (LinesGraphicItemFactory))
    None)
  (defn getInstance_j1_1 [self #^ str itemName]
    (setv graphicsItemInterfaceFactoryInterface (self.graphicItems.get itemName))
    (when (is graphicsItemInterfaceFactoryInterface None)
      (setv graphicsItemInterfaceFactoryInterface self.DEFAULT))
    (return graphicsItemInterfaceFactoryInterface))
  (defn getInstance_j1_2 [self #^ BasicArrayList graphicItemNodeList]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder [GraphicItemBuilder])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.log.LOGGING [LOGGING])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (setv numberOfItems (graphicItemNodeList.size))
    (setv graphicItemHashMap (. (StdUtil.getInstance) (createHashMap)))
    (when (LOGGING.contains LOGGING.MENUEVENT)
      None)
    (for [index (range 0 numberOfItems)]
      (setv graphicItem (GraphicItemBuilder.getInstance (graphicItemNodeList.get index)))
      (graphicItemHashMap.put (graphicItem.getTreeNode) graphicItem))
    (return graphicItemHashMap))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (return ((. (get __class__.__dict__ "getInstance_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getInstance_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from org.allbinary.log.LOGGING import LOGGING
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Node import Node
(import org.allbinary.graphics.j2me.workarea.tools.SelectionToolFactory [SelectionToolFactory])
(defn _GraphicItemFactory_instance []
  (return (GraphicItemFactory)))

(lazy_static GraphicItemFactory "instance" _GraphicItemFactory_instance)

