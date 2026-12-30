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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PointsDomUtil []
  (setv #^ PointsDomUtil instance None)
  (defn _init_fields [self]
    (setv self.LINES "lines")
    (setv self.POINTONE "pointOne")
    (setv self.POINTTWO "pointTwo")
    (setv self.ROTATEDPOINTONE "rotatedPointOne")
    (setv self.ROTATEDPOINTTWO "rotatedPointTwo")
    (setv self.LINE "line")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PointsDomUtil.instance))
  (defn toDom [self #^ CanvasDom canvasDom #^ BasicArrayList pointVector]
    (import org.allbinary.graphics.j2me.workarea.tools.PointsUtil [PointsUtil])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel [WorkAreaJPanel])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom [CanvasDom])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.Document [Document])
    (setv tempPointVector (. (PointsUtil.getInstance) (doTransforms pointVector (float (canvasDom.getAngle)) (. (PointFactory.getInstance) (createXY (. (canvasDom.getDimension) (getWidth)) (. (canvasDom.getDimension) (getHeight)))))))
    (setv document (WorkAreaJPanel.getDocument))
    (setv linesNode (document.createElement self.LINES))
    (setv size2 (tempPointVector.size))
    (setv size (pointVector.size))
    (setv firstPoint None)
    (setv rotatedFirstPoint None)
    (setv index 0)
    (when (and (< index size) (< index size2))
      (setv rotatedFirstPoint (tempPointVector.get index))
      (setv firstPoint (pointVector.get index))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (while (and (< index size) (< index size2))
      (setv lineNode (document.createElement self.LINE))
      (setv rotatedSecondPoint (tempPointVector.get index))
      (setv secondPoint (pointVector.get index))
      (setv pointOneNode (self.getPointNode firstPoint self.POINTONE))
      (setv pointTwoNode (self.getPointNode secondPoint self.POINTTWO))
      (setv rotatedPointOneNode (self.getPointNode rotatedFirstPoint self.ROTATEDPOINTONE))
      (setv rotatedPointTwoNode (self.getPointNode rotatedSecondPoint self.ROTATEDPOINTTWO))
      (lineNode.appendChild pointOneNode)
      (lineNode.appendChild pointTwoNode)
      (lineNode.appendChild rotatedPointOneNode)
      (lineNode.appendChild rotatedPointTwoNode)
      (setv firstPoint secondPoint)
      (setv rotatedFirstPoint rotatedSecondPoint)
      (linesNode.appendChild lineNode)
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (return linesNode))
  (defn getPointNode [self #^ GPoint point #^ str pointName]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel [WorkAreaJPanel])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.Document [Document])
    (setv document (WorkAreaJPanel.getDocument))
    (setv pointNode (document.createElement pointName))
    (setv xNode (document.createElement (. (PositionStrings.getInstance) X)))
    (setv xTextNode (document.createTextNode (java_str (point.getX))))
    (xNode.appendChild xTextNode)
    (setv yNode (document.createElement (. (PositionStrings.getInstance) Y)))
    (setv yTextNode (document.createTextNode (java_str (point.getY))))
    (yNode.appendChild yTextNode)
    (pointNode.appendChild xNode)
    (pointNode.appendChild yNode)
    (return pointNode)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.j2me.workarea.WorkAreaJPanel import WorkAreaJPanel
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasDom import CanvasDom
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Node import Node
; from org.w3c.dom.Document import Document
(defn _PointsDomUtil_instance []
  (return (PointsDomUtil)))

(lazy_static PointsDomUtil "instance" _PointsDomUtil_instance)

