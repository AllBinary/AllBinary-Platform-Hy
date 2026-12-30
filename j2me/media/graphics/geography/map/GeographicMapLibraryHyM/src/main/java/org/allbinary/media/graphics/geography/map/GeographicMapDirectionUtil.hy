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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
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
  (defn getDirectionFromCellPositionToAdjacentCellPosition [self #^ GeographicMapCellPosition fromGeographicMapCellPosition #^ GeographicMapCellPosition toGeographicMapCellPosition]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (setv fromColumn (fromGeographicMapCellPosition.getColumn))
    (setv fromRow (fromGeographicMapCellPosition.getRow))
    (setv goColumn (toGeographicMapCellPosition.getColumn))
    (setv goRow (toGeographicMapCellPosition.getRow))
    (setv directionFactory (DirectionFactory.getInstance))
    (cond
      (= (if (and (<= (setx _jw (- fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
        (return directionFactory.LEFT)
      (= (if (and (<= (setx _jw (+ fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
        (return directionFactory.RIGHT)
      (= (if (and (<= (setx _jw (- fromRow 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goRow)
        (return directionFactory.UP)
      (= (if (and (<= (setx _jw (+ fromRow 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goRow)
        (return directionFactory.DOWN)
      (is fromGeographicMapCellPosition toGeographicMapCellPosition)
        (return directionFactory.NO_DIRECTION)
      (and (= fromRow goRow) (= fromColumn goColumn))
        (raise (Exception self.MESSAGE)))
    (return directionFactory.NOT_BORDERED_WITH))
  (defn getEightDirectionFromCellPositionToAdjacentCellPosition [self #^ GeographicMapCellPosition fromGeographicMapCellPosition #^ GeographicMapCellPosition toGeographicMapCellPosition]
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
          (= (if (and (<= (setx _jw (- fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
            (return directionFactory.LEFT)
          (= (if (and (<= (setx _jw (+ fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
            (return directionFactory.RIGHT))
      (= (if (and (<= (setx _jw (- fromRow 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goRow)
        (do
          (when (= fromColumn goColumn)
            (return directionFactory.UP))
          (cond
            (= (if (and (<= (setx _jw (- fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
              (return directionFactory.UP_LEFT)
            (= (if (and (<= (setx _jw (+ fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
              (return directionFactory.UP_RIGHT)))
      (= (if (and (<= (setx _jw (+ fromRow 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goRow)
        (do
          (when (= fromColumn goColumn)
            (return directionFactory.DOWN))
          (cond
            (= (if (and (<= (setx _jw (- fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
              (return directionFactory.DOWN_LEFT)
            (= (if (and (<= (setx _jw (+ fromColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) goColumn)
              (return directionFactory.DOWN_RIGHT)))
      (is fromGeographicMapCellPosition toGeographicMapCellPosition)
        (return directionFactory.NO_DIRECTION)
      (and (= fromRow goRow) (= fromColumn goColumn))
        (raise (Exception self.MESSAGE)))
    (return directionFactory.NOT_BORDERED_WITH))
  (defn getDirectionFromCellPositionToCellPosition [self #^ GeographicMapCellPosition fromGeographicMapCellPosition #^ GeographicMapCellPosition toGeographicMapCellPosition]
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
  (defn getEightDirectionFromCellPositionToCellPosition [self #^ GeographicMapCellPosition fromGeographicMapCellPosition #^ GeographicMapCellPosition toGeographicMapCellPosition]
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
      (is fromGeographicMapCellPosition toGeographicMapCellPosition)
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

