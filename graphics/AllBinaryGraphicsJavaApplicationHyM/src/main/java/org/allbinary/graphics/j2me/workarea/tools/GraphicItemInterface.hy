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
; Java interface
(defclass GraphicItemInterface []
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn setColor [self #^ Color color]
    (raise (NotImplementedError)))
  (defn getTreeNode [self]
    (raise (NotImplementedError)))
  (defn getPointsInterface [self]
    (raise (NotImplementedError)))
  (defn setPointsInterface [self #^ Points points]
    (raise (NotImplementedError)))
  (defn isValid [self]
    (raise (NotImplementedError)))
  (defn isActive [self]
    (raise (NotImplementedError)))
  (defn deactivate [self]
    (raise (NotImplementedError)))
  (defn activate [self]
    (raise (NotImplementedError)))
  (defn setFulcrumPoint [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn translate [self #^ int x #^ int y]
    (raise (NotImplementedError)))
  (defn setRotate [self #^ float theta]
    (raise (NotImplementedError)))
  (defn addRotate [self #^ float theta]
    (raise (NotImplementedError)))
  (defn setAngle [self #^ float angle]
    (raise (NotImplementedError)))
  (defn addAngle [self #^ float angle]
    (raise (NotImplementedError)))
  (defn getAngle [self]
    (raise (NotImplementedError)))
  (defn paint [self #^ Graphics g #^ float canvasAngle #^ IntegerDimension dimension #^ int x #^ int y]
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (raise (NotImplementedError)))
  (defn toDom [self #^ CanvasDom canvasDom]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom [CanvasDom])
    (import org.w3c.dom.Node [Node])
    (raise (NotImplementedError)))
  (defn removePoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn addPoint [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn mouseClicked [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseEntered [self #^ MouseEvent mouseEvent]
    (raise (NotImplementedError)))
  (defn mouseExited [self #^ MouseEvent mouseEvent]
    (raise (NotImplementedError)))
  (defn mousePressed [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseReleased [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseDragged [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseMoved [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn keyPressed [self #^ KeyEvent keyEvent]
    (raise (NotImplementedError)))
  (defn keyReleased [self #^ KeyEvent keyEvent]
    (raise (NotImplementedError)))
  (defn keyTyped [self #^ KeyEvent keyEvent]
    (raise (NotImplementedError)))
  (defn duplicate [self]
    (raise (NotImplementedError))))

; from java.awt.Color import Color
; from java.awt.Graphics import Graphics
; from javax.swing.tree.MutableTreeNode import MutableTreeNode
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasDom import CanvasDom
; from org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension import IntegerDimension
; from org.w3c.dom.Node import Node
; from java.awt.event.KeyEvent import KeyEvent
; from java.awt.event.MouseEvent import MouseEvent

