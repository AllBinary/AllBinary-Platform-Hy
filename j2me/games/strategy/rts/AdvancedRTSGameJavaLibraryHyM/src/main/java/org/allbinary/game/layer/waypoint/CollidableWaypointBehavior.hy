; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.waypoint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.CollidableRTSBehavior [CollidableRTSBehavior])
(defclass [java_inherited_overloads] CollidableWaypointBehavior [CollidableRTSBehavior]
  (defn __init__ [self collidable]
    (. (super) (__init__ collidable))
    None)
  (defn isCollision [self ownerLayer collisionLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (return False))
  (defn collide [self ownerLayer collisionLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    None)
  (defn isCollisionInterface [self ownerLayer collidableInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    (return False))
  (defn collideInterface [self ownerLayer collidableInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
    None))

; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface

