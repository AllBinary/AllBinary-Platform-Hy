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
; package org.allbinary.game.collision
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.collision.CollidableBaseBehavior [CollidableBaseBehavior])
(defclass [java_inherited_overloads] CollidableNeverCollideBehavior [CollidableBaseBehavior]
  (defn __init__ [self isCollidable]
    (. (super) (__init__ isCollidable))
    None)
  (defn isCollision [self ownerLayer allbinaryCollidableLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (return False))
  (defn collide [self ownerLayer allbinaryCollidableLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    None)
  (defn collideInterface [self ownerLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    None)
  (defn isCollisionInterface [self ownerLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (return False)))

; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer

