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
; package org.allbinary.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AngleIncrementInfoFactory []
  (setv #^ AngleIncrementInfoFactory instance None)
  (defn _init_fields [self]
    (setv self.angleIncrementInfo (* [None] (. (AngleFactory.getInstance) TOTAL_ANGLE)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AngleIncrementInfoFactory.instance))
  (defn getAt [self #^ int angleIncrement]
    (import org.allbinary.math.AngleIncrementInfo [AngleIncrementInfo])
    (setv halfAngleIncrement (>> (int angleIncrement) (& (int 1) 31)))
    (setv angleIncrementInfo None)
    (setv angleIncrementInfoCanBeNull (get self.angleIncrementInfo halfAngleIncrement))
    (if (is angleIncrementInfoCanBeNull None)
      (do
        (setv angleIncrementInfo (AngleIncrementInfo angleIncrement))
        (setv (get self.angleIncrementInfo halfAngleIncrement) angleIncrementInfo)
        (return angleIncrementInfo))
      (setv angleIncrementInfo angleIncrementInfoCanBeNull))
    (return angleIncrementInfo)))

(import org.allbinary.math.AngleFactory [AngleFactory])
(defn _AngleIncrementInfoFactory_instance []
  (return (AngleIncrementInfoFactory)))

(lazy_static AngleIncrementInfoFactory "instance" _AngleIncrementInfoFactory_instance)

