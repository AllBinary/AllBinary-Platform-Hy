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
; package org.allbinary.graphics.j2me.workarea.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass CanvasDom []
  (setv #^ str FRAME "frame")
  (setv #^ str ROTATE "rotate")
  (setv #^ str SIZE "size")
  (setv #^ str X "X")
  (setv #^ str Y "Y")
  (setv #^ str ZOOM "zoom")
  (setv #^ str GRID "grid")
  (setv #^ str ENABLED "enabled")
  (setv #^ str POSSIBLE "possible")
  (setv #^ str GRAPHICITEMS "graphicItems")
  (setv #^ str REAL_SIZE "realSize")
  (defn _init_fields [self]
    (import org.allbinary.graphics.GraphicsStrings [GraphicsStrings])
    (setv self.graphicsStrings (GraphicsStrings.getInstance))
    (when (not-in "graphicItemHashMap" (vars self))
      (setv self.graphicItemHashMap None))
    (when (not-in "angle" (vars self))
      (setv self.angle 0.0))
    (when (not-in "dimension" (vars self))
      (setv self.dimension None))
    (when (not-in "grid" (vars self))
      (setv self.grid None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ Node canvasNode]
    (import org.allbinary.graphics.j2me.workarea.canvas.Grid [Grid])
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory [GraphicItemFactory])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.grid (Grid))
    (setattr self.grid "grid" (. (PointFactory.getInstance) (createXY 0 0)))
    (setv self.dimension (IntegerDimension 0 0))
    (setv name (canvasNode.getNodeName))
    (if (= (java_compare_to name CanvasDom.FRAME) 0)
      (do
        (setv self.graphicItemHashMap (. (StdUtil.getInstance) (createHashMap)))
        (setv angleNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.ROTATE (canvasNode.getChildNodes))))
        (setv angleTextNode (angleNode.getFirstChild))
        (setv angle (float (float (angleTextNode.getNodeValue))))
        (self.setAngle angle)
        (setv sizeNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.SIZE (canvasNode.getChildNodes))))
        (setv xNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.X (sizeNode.getChildNodes))))
        (setv xTextNode (xNode.getFirstChild))
        (setv x (int (int (xTextNode.getNodeValue))))
        (setv yNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.Y (sizeNode.getChildNodes))))
        (setv yTextNode (yNode.getFirstChild))
        (setv y (int (int (yTextNode.getNodeValue))))
        (self.setWorkArea x y)
        (setv zoomNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.ZOOM (canvasNode.getChildNodes))))
        (setv zoomTextNode (zoomNode.getFirstChild))
        (self.grid.setZoom (int (int (zoomTextNode.getNodeValue))))
        (setv gridNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.GRID (canvasNode.getChildNodes))))
        (setv gridSizeNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.SIZE (gridNode.getChildNodes))))
        (setv gridXNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.X (gridSizeNode.getChildNodes))))
        (setv gridXTextNode (gridXNode.getFirstChild))
        (setv gridX (int (int (gridXTextNode.getNodeValue))))
        (setv gridYNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.Y (gridSizeNode.getChildNodes))))
        (setv gridYTextNode (gridYNode.getFirstChild))
        (setv gridY (int (int (gridYTextNode.getNodeValue))))
        (self.setGrid gridX gridY)
        (setv enableNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.ENABLED (gridNode.getChildNodes))))
        (setv enableTextNode (enableNode.getFirstChild))
        (self.grid.showGrid (enableTextNode.getNodeValue))
        (setv possibleNode (. (DomHelper.getInstance) (searchNodeList CanvasDom.POSSIBLE (gridNode.getChildNodes))))
        (setv possibleTextNode (possibleNode.getFirstChild))
        (setattr self.grid "isGridPossible_field" (possibleTextNode.getNodeValue))
        (setv graphicItemNodeList (. (DomHelper.getInstance) (getChildrenWithoutTextNodes CanvasDom.GRAPHICITEMS (canvasNode.getChildNodes))))
        (when (is-not graphicItemNodeList None)
          (setv self.graphicItemHashMap (. (GraphicItemFactory.getInstance) (getInstance graphicItemNodeList)))))
      (raise (Exception (+ "Frame Element Not Found but Found: " (if (is-not name None) name "null")))))
    None)
  (defn _constructor1_2 [self #^ CanvasJPanel canvasJPanel]
    (import org.allbinary.graphics.j2me.workarea.canvas.Grid [Grid])
    (__class__._init_fields self)
    (setv self.angle (canvasJPanel.getAngle))
    (setv self.graphicItemHashMap (canvasJPanel.getGraphicItemHashMap))
    (setv self.dimension (canvasJPanel.getCanvasDimension))
    (setv self.grid (Grid (canvasJPanel.getGrid)))
    (setv self.angle (canvasJPanel.getAngle))
    None)
  (defn getAngle [self]
    (return self.angle))
  (defn getGraphicItemHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.graphicItemHashMap))
  (defn setAngle [self #^ float angle]
    (setv self.angle angle)
    None)
  (defn setWorkArea [self #^ int x #^ int y]
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (self.setDimension (IntegerDimension x y))
    None)
  (defn setGrid [self #^ int gridX #^ int gridY]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (setattr self.grid "grid" (. (PointFactory.getInstance) (createXY gridX gridY)))
    None)
  (defn getPointNode [self #^ GPoint point #^ str pointName]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel [WorkAreaJPanel])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.Document [Document])
    (setv document (WorkAreaJPanel.getDocument))
    (setv pointNode (document.createElement pointName))
    (setv xNode (document.createElement CanvasDom.X))
    (setv xTextNode (document.createTextNode (java_str (point.getX))))
    (xNode.appendChild xTextNode)
    (setv yNode (document.createElement CanvasDom.Y))
    (setv yTextNode (document.createTextNode (java_str (point.getY))))
    (yNode.appendChild yTextNode)
    (pointNode.appendChild xNode)
    (pointNode.appendChild yNode)
    (return pointNode))
  (defn toDom [self]
    (import org.allbinary.animation.vector.VectorCenterGenerator [VectorCenterGenerator])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel [WorkAreaJPanel])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem [LinesGraphicItem])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.Document [Document])
    (setv document (WorkAreaJPanel.getDocument))
    (setv frameNode (document.createElement CanvasDom.FRAME))
    (setv angleNode (document.createElement CanvasDom.ROTATE))
    (setv angleTextNode (document.createTextNode (str (float (self.getAngle)))))
    (angleNode.appendChild angleTextNode)
    (setv sizeNode (self.getPointNode (. (PointFactory.getInstance) (createXY (. (self.getDimension) (getWidth)) (. (self.getDimension) (getHeight)))) CanvasDom.SIZE))
    (setv zoomNode (document.createElement CanvasDom.ZOOM))
    (setv zoomTextNode (document.createTextNode (str (int (. (self.getGrid) (getZoom))))))
    (zoomNode.appendChild zoomTextNode)
    (setv gridNode (document.createElement CanvasDom.GRID))
    (setv gridSizeNode (self.getPointNode (. (self.getGrid) grid) CanvasDom.SIZE))
    (gridNode.appendChild gridSizeNode)
    (setv enableNode (document.createElement CanvasDom.ENABLED))
    (setv enableTextNode (document.createTextNode (str (java_predicate (self.getGrid) "isGridOn"))))
    (enableNode.appendChild enableTextNode)
    (gridNode.appendChild enableNode)
    (setv possibleNode (document.createElement CanvasDom.POSSIBLE))
    (setv possibleTextNode (document.createTextNode (str (java_predicate (self.getGrid) "isGridPossible"))))
    (possibleNode.appendChild possibleTextNode)
    (gridNode.appendChild possibleNode)
    (setv realSizeNode (document.createElement CanvasDom.REAL_SIZE))
    (setv vectorCenterGenerator (VectorCenterGenerator))
    (vectorCenterGenerator.calculate (self.getGraphicItemHashMap))
    (setv widthNode (document.createElement self.graphicsStrings.WIDTH))
    (setv widthTextNode (document.createTextNode (java_str (vectorCenterGenerator.getWidth))))
    (widthNode.appendChild widthTextNode)
    (realSizeNode.appendChild widthNode)
    (setv heightNode (document.createElement self.graphicsStrings.HEIGHT))
    (setv heightTextNode (document.createTextNode (java_str (vectorCenterGenerator.getHeight))))
    (heightNode.appendChild heightTextNode)
    (realSizeNode.appendChild heightNode)
    (frameNode.appendChild angleNode)
    (frameNode.appendChild sizeNode)
    (frameNode.appendChild zoomNode)
    (frameNode.appendChild gridNode)
    (frameNode.appendChild realSizeNode)
    (setv graphicItemNode (document.createElement CanvasDom.GRAPHICITEMS))
    (setv graphicItemArray (. (self.getGraphicItemHashMap) (keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv item (self.graphicItemHashMap.get (get graphicItemArray index)))
      (when (= (item.getName) (LinesGraphicItem.getStaticName))
        (when (java_predicate item "isValid")
          (graphicItemNode.appendChild (item.toDom self)))))
    (frameNode.appendChild graphicItemNode)
    (return frameNode))
  (defn getDimension [self]
    (return self.dimension))
  (defn setDimension [self #^ IntegerDimension dimension]
    (setv self.dimension dimension)
    None)
  (defn getGrid [self]
    (return self.grid)))

; from java.util.HashMap import HashMap
; from org.allbinary.animation.vector.VectorCenterGenerator import VectorCenterGenerator
; from org.allbinary.dom.DomHelper import DomHelper
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.j2me.workarea.WorkAreaJPanel import WorkAreaJPanel
; from org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory import GraphicItemFactory
; from org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface import GraphicItemInterface
; from org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem import LinesGraphicItem
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Node import Node
; from org.w3c.dom.Document import Document

