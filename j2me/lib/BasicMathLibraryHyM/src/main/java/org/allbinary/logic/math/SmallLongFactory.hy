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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SmallLongFactory []
  (setv #^ SmallLongFactory instance None)
  (defn _init_fields [self]
    (setv self.NEGATIVE_MAX 500)
    (setv self.POSITIVE_MAX 0x2d1)
    (setv self.INTEGER_ARRAY (* [None] (+ self.NEGATIVE_MAX self.POSITIVE_MAX)))
    (setv self.STRING_ARRAY (* [None] (+ self.NEGATIVE_MAX self.POSITIVE_MAX)))
    (setv self.MIN 0)
    (setv self.lastMin 0)
    (setv self.lastNegativeMin 0)
    None)
  (defn [staticmethod] getInstance []
    (return SmallLongFactory.instance))
  (defn initWithRange [self value negativeValue]
    (for [index (range (- value 1) (- self.lastMin 1) (- 1))]
      (setv (get self.INTEGER_ARRAY (+ index self.NEGATIVE_MAX)) (int index)))
    (for [index (range (- negativeValue 1) (- self.lastNegativeMin 1) (- 1))]
      (setv (get self.INTEGER_ARRAY index) (int (- index))))
    (when (< self.lastMin value)
      (setv self.lastMin value)
      (setv self.MIN value))
    (when (< self.lastNegativeMin negativeValue)
      (setv self.lastNegativeMin negativeValue))
    None)
  (defn init [self]
    (when (is (get self.INTEGER_ARRAY 0) None)
      (when (or (< self.lastMin self.POSITIVE_MAX) (< self.lastNegativeMin self.NEGATIVE_MAX))
        (for [index (range (- self.POSITIVE_MAX 1) (- self.lastMin 1) (- 1))]
          (setv (get self.INTEGER_ARRAY (+ index self.NEGATIVE_MAX)) (int index)))
        (for [index (range (- self.NEGATIVE_MAX 1) (- self.lastNegativeMin 1) (- 1))]
          (setv (get self.INTEGER_ARRAY index) (int (- index))))
        (setv self.lastMin self.POSITIVE_MAX)
        (setv self.lastNegativeMin self.NEGATIVE_MAX)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstanceNoThrow [self index]
    (when (> (+ index self.NEGATIVE_MAX) (- (len self.INTEGER_ARRAY) 1))
      (return (get self.INTEGER_ARRAY (+ (- 1) self.NEGATIVE_MAX))))
    (return (get self.INTEGER_ARRAY (+ index self.NEGATIVE_MAX))))
  (defn getString [self index]
    (setv i (+ index self.NEGATIVE_MAX))
    (when (is (get self.STRING_ARRAY i) None)
      (setv (get self.STRING_ARRAY i) (str (get self.INTEGER_ARRAY i))))
    (return (get self.STRING_ARRAY i))))

(defn _SmallLongFactory_instance []
  (return (SmallLongFactory)))

(lazy_static SmallLongFactory "instance" _SmallLongFactory_instance)

