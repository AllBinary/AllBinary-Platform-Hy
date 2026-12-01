; Generated Code Do Not Modify
; package org.allbinary.game.collision
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.collision.CollisionProcessor [CollisionProcessor])
(defclass [java_inherited_overloads] CollisionThreedProcessor [CollisionProcessor]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn isCollision [self myLayer myLayer2]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (if (or (>= (myLayer2.getXP) (myLayer.getX2)) (>= (myLayer2.getYP) (myLayer.getY2)) (<= (myLayer2.getX2) (myLayer.getXP)) (<= (myLayer2.getY2) (myLayer.getYP)) (< (myLayer2.getZP) (myLayer.getZ2)) (> (myLayer2.getZ2) (myLayer.getZP)))
      (return False)
      (return True))
    None))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

