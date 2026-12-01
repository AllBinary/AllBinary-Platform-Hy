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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GeographicMapDirectionUtil []
  (setv #^ GeographicMapDirectionUtil instance None)
  (defn _init_fields [self]
    (setv self.MESSAGE "Cell Position should have been cached!!!")
    (setv self.ERROR "Error: ")
    (setv self.EQUAL " == ")
    None)
  (defn [staticmethod] getInstance []
    (return GeographicMapDirectionUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getDirectionFromCellPositionToAdjacentCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (setv fromColumn (fromGeographicMapCellPosition.getColumn))
    (setv fromRow (fromGeographicMapCellPosition.getRow))
    (setv goColumn (toGeographicMapCellPosition.getColumn))
    (setv goRow (toGeographicMapCellPosition.getRow))
    (setv directionFactory (DirectionFactory.getInstance))
    (cond
      (= (- fromColumn 1) goColumn)
        (return directionFactory.LEFT)
      (= (+ fromColumn 1) goColumn)
        (return directionFactory.RIGHT)
      (= (- fromRow 1) goRow)
        (return directionFactory.UP)
      (= (+ fromRow 1) goRow)
        (return directionFactory.DOWN)
      (= fromGeographicMapCellPosition toGeographicMapCellPosition)
        (return directionFactory.NO_DIRECTION)
      (and (= fromRow goRow) (= fromColumn goColumn))
        (raise (Exception self.MESSAGE)))
    (return directionFactory.NOT_BORDERED_WITH))
  (defn getEightDirectionFromCellPositionToAdjacentCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (setv fromColumn (fromGeographicMapCellPosition.getColumn))
    (setv fromRow (fromGeographicMapCellPosition.getRow))
    (setv goColumn (toGeographicMapCellPosition.getColumn))
    (setv goRow (toGeographicMapCellPosition.getRow))
    (setv directionFactory (DirectionFactory.getInstance))
    (cond
      (= fromRow goRow)
        (cond
          (= (- fromColumn 1) goColumn)
            (return directionFactory.LEFT)
          (= (+ fromColumn 1) goColumn)
            (return directionFactory.RIGHT))
      (= (- fromRow 1) goRow)
        (do
          (when (= fromColumn goColumn)
            (return directionFactory.UP))
          (cond
            (= (- fromColumn 1) goColumn)
              (return directionFactory.UP_LEFT)
            (= (+ fromColumn 1) goColumn)
              (return directionFactory.UP_RIGHT)))
      (= (+ fromRow 1) goRow)
        (do
          (when (= fromColumn goColumn)
            (return directionFactory.DOWN))
          (cond
            (= (- fromColumn 1) goColumn)
              (return directionFactory.DOWN_LEFT)
            (= (+ fromColumn 1) goColumn)
              (return directionFactory.DOWN_RIGHT)))
      (= fromGeographicMapCellPosition toGeographicMapCellPosition)
        (return directionFactory.NO_DIRECTION)
      (and (= fromRow goRow) (= fromColumn goColumn))
        (raise (Exception self.MESSAGE)))
    (return directionFactory.NOT_BORDERED_WITH))
  (defn getDirectionFromCellPositionToCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (setv fromColumn (fromGeographicMapCellPosition.getColumn))
    (setv fromRow (fromGeographicMapCellPosition.getRow))
    (setv goColumn (toGeographicMapCellPosition.getColumn))
    (setv goRow (toGeographicMapCellPosition.getRow))
    (setv directionFactory (DirectionFactory.getInstance))
    (cond
      (> fromColumn goColumn)
        (return directionFactory.LEFT)
      (< fromColumn goColumn)
        (return directionFactory.RIGHT)
      (> fromRow goRow)
        (return directionFactory.UP)
      (< fromRow goRow)
        (return directionFactory.DOWN))
    (setv stringMaker (StringMaker))
    (setv string (str (. (stringMaker.append (CellPosition.toStringCellPosition fromGeographicMapCellPosition)) (append " == ") (append (CellPosition.toStringCellPosition toGeographicMapCellPosition)))))
    (stringMaker.delete 0 (stringMaker.length))
    (raise (Exception (str (. (stringMaker.append "Error: ") (append string))))))
  (defn getEightDirectionFromCellPositionToCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (setv fromColumn (fromGeographicMapCellPosition.getColumn))
    (setv fromRow (fromGeographicMapCellPosition.getRow))
    (setv goColumn (toGeographicMapCellPosition.getColumn))
    (setv goRow (toGeographicMapCellPosition.getRow))
    (setv directionFactory (DirectionFactory.getInstance))
    (cond
      (= fromGeographicMapCellPosition toGeographicMapCellPosition)
        (return directionFactory.NO_DIRECTION)
      (= fromRow goRow)
        (cond
          (> fromColumn goColumn)
            (return directionFactory.LEFT)
          (< fromColumn goColumn)
            (return directionFactory.RIGHT))
      (> fromRow goRow)
        (cond
          (> fromColumn goColumn)
            (return directionFactory.UP_LEFT)
          (< fromColumn goColumn)
            (return directionFactory.UP_RIGHT)
          (= fromColumn goColumn)
            (return directionFactory.UP))
      (< fromRow goRow)
        (cond
          (> fromColumn goColumn)
            (return directionFactory.DOWN_LEFT)
          (< fromColumn goColumn)
            (return directionFactory.DOWN_RIGHT)
          (= fromColumn goColumn)
            (return directionFactory.DOWN)))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.ERROR)
    (stringBuffer.append (CellPosition.toStringCellPosition fromGeographicMapCellPosition))
    (stringBuffer.append self.EQUAL)
    (stringBuffer.append (CellPosition.toStringCellPosition toGeographicMapCellPosition))
    (raise (Exception (str stringBuffer)))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.graphics.CellPosition import CellPosition
(defn _GeographicMapDirectionUtil_instance []
  (return (GeographicMapDirectionUtil)))

(lazy_static GeographicMapDirectionUtil "instance" _GeographicMapDirectionUtil_instance)

