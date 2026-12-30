; Generated Code Do Not Modify
; package org.allbinary.game.collision
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.collision.CollisionProcessor [CollisionProcessor])
(defclass [java_inherited_overloads] CollisionThreedProcessor [CollisionProcessor]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn isCollision [self #^ AllBinaryLayer myLayer #^ AllBinaryLayer myLayer2]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (if (or (>= (myLayer2.getXP) (myLayer.getX2)) (>= (myLayer2.getYP) (myLayer.getY2)) (<= (myLayer2.getX2) (myLayer.getXP)) (<= (myLayer2.getY2) (myLayer.getYP)) (< (myLayer2.getZP) (myLayer.getZ2)) (> (myLayer2.getZ2) (myLayer.getZP)))
      (return False)
      (return True))
    None))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

