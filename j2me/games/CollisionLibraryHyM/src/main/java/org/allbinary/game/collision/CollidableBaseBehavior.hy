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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.collision.CollidableInterface [CollidableInterface])
(defclass CollidableBaseBehavior [CollidableInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.layerCollisionUtil (LayerCollisionUtil.getInstance))
    (setv self.collidable True)
    None)
  (defn __init__ [self #^ bool collidable]
    (__class__._init_fields self)
    (setv self.collidable collidable)
    None)
  (defn update [self]
    None)
  (defn getName [self]
    (return (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self)))))
  (defn setCollidable [self #^ bool collidable]
    (setv self.collidable collidable)
    None)
  (defn isCollidable [self #^ CollidableCompositeLayer ownerLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (return self.collidable))
  (defn collide [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer allbinaryCollidableLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (raise (Exception (str (. (StringMaker) (append self.commonStrings.NOT_IMPLEMENTED) (append (. (CommonLabels.getInstance) COLON_SEP)) (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self)))))))))
  (defn isCollision [self #^ CollidableCompositeLayer ownerLayer #^ CollidableCompositeLayer collisionLayer]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (return (self.layerCollisionUtil.isCollision ownerLayer collisionLayer)))
  (defn isCollisionInterface [self #^ CollidableCompositeLayer ownerLayer #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (self.layerCollisionUtil.isCollision ownerLayer collidableInterfaceCompositeInterface)))
  (defn collideInterface [self #^ CollidableCompositeLayer ownerLayer #^ CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn paint [self #^ CollidableCompositeLayer ownerLayer #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    None)
  (defn getCollisionTypeWith [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.game.collision.CollisionTypeFactory [CollisionTypeFactory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (. (CollisionTypeFactory.getInstance) NONE))))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.game.collision.LayerCollisionUtil [LayerCollisionUtil])

