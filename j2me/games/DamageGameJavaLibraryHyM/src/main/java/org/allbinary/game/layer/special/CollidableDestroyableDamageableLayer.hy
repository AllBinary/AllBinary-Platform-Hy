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
; package org.allbinary.game.layer.special
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.combat.damage.DamageableInterface [DamageableInterface])
(import org.allbinary.game.combat.destroy.DestroyableInterface [DestroyableInterface])
(import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
(import org.allbinary.game.layer.pickup.PickupCompositeInterface [PickupCompositeInterface])
(import org.allbinary.game.layer.special.SpecialGameInputInterface [SpecialGameInputInterface])
(defclass [java_inherited_overloads] CollidableDestroyableDamageableLayer [#* (java_bases CollidableCompositeLayer DestroyableInterface DamageableInterface PickupCompositeInterface SpecialGameInputInterface)]
  (setv #^ object NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER None)
  (setv #^ str READYFOREXPLOSION "ReadyForExplosion: ")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "groupInterface" None))
    (. (vars self) (setdefault "readyForExplosion" False))
    (. (vars self) (setdefault "initWidth" 0))
    (. (vars self) (setdefault "initHeight" 0))
    (. (vars self) (setdefault "initX" 0))
    (. (vars self) (setdefault "initY" 0))
    (. (vars self) (setdefault "initZ" 0))
    (. (vars self) (setdefault "partInterfaceArrayP" None))
    (. (vars self) (setdefault "pickupBehavior" None))
    (. (vars self) (setdefault "allBinaryGameLayerManagerP" None))
    (. (vars self) (setdefault "isDraggable" False))
    (. (vars self) (setdefault "isDragged" False))
    (. (vars self) (setdefault "isDropped" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.part.PartInterfaceUtil [PartInterfaceUtil])
    (when (not-in "groupInterface" (vars self))
      (setv self.groupInterface None))
    (when (not-in "readyForExplosion" (vars self))
      (setv self.readyForExplosion False))
    (when (not-in "initWidth" (vars self))
      (setv self.initWidth 0))
    (when (not-in "initHeight" (vars self))
      (setv self.initHeight 0))
    (when (not-in "initX" (vars self))
      (setv self.initX 0))
    (when (not-in "initY" (vars self))
      (setv self.initY 0))
    (when (not-in "initZ" (vars self))
      (setv self.initZ 0))
    (setv self.partInterfaceArrayP (PartInterfaceUtil.getZeroArray))
    (when (not-in "pickupBehavior" (vars self))
      (setv self.pickupBehavior None))
    (setv self.allBinaryGameLayerManagerP (AllBinaryGameLayerManager.getNullInstance))
    (setv self.isDraggable False)
    (setv self.isDragged False)
    (setv self.isDropped False)
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (when (is CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER (. (NullUtil.getInstance) NULL_OBJECT))
      (setv CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER (CollidableDestroyableDamageableLayer (. (BasicGroupFactory.getInstance) NONE_ARRAY) (. (StringUtil.getInstance) EMPTY_STRING) RectangleFactory.SINGLETON ViewPositionBase.NULL_VIEW_POSITION)))
    (return CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER))
  (defn __init__ [self #^ (get list Group) groupInterface #^ str name #^ Rectangle layerInfo #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory [CollidableNeverCollideBehaviorFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.pickup.PickupBehavior [PickupBehavior])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ name layerInfo viewPosition (CollidableNeverCollideBehaviorFactory.getInstance)))
    (__class__._init_fields self)
    (setv self.initWidth (layerInfo.getWidth))
    (setv self.initHeight (layerInfo.getHeight))
    (setv self.groupInterface groupInterface)
    (setv self.pickupBehavior (PickupBehavior.getNullInstance))
    None)
  (defn initPosition [self]
    (self.setPosition self.initX self.initY self.initZ)
    None)
  (defn initPositionXYZ [self #^ int x #^ int y #^ int z]
    (setv self.initX x)
    (setv self.initY y)
    (setv self.initZ z)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    None)
  (defn damage [self #^ int damage #^ int damageType]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn getDamage [self #^ int damageType]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn isDestroyed [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn getGroupInterface [self]
    (import org.allbinary.game.identification.Group [Group])
    (return self.groupInterface))
  (defn setGroupInterface [self #^ (get list Group) teamInterface]
    (import org.allbinary.game.identification.Group [Group])
    (setv self.groupInterface teamInterface)
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (setv self.allBinaryGameLayerManagerP allBinaryGameLayerManager)
    (when (is self.allBinaryGameLayerManagerP None)
      (raise (RuntimeError)))
    None)
  (defn isReadyForExplosion [self]
    (return self.readyForExplosion))
  (defn setReadyForExplosion [self #^ bool isReadyForExplosion]
    (setv self.readyForExplosion isReadyForExplosion)
    None)
  (defn getInitWidth [self]
    (return self.initWidth))
  (defn getInitHeight [self]
    (return self.initHeight))
  (defn getInitX [self]
    (return self.initX))
  (defn getInitY [self]
    (return self.initY))
  (defn up [self]
    None)
  (defn down [self]
    None)
  (defn right [self]
    None)
  (defn left [self]
    None)
  (defn strafeLeft [self]
    None)
  (defn strafeRight [self]
    None)
  (defn fire [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn special1 [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn special2 [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn special3 [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn special4 [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn special5 [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn upAnalog [self #^ int yAnalogValue]
    None)
  (defn downAnalog [self #^ int yAnalogValue]
    None)
  (defn rightAnalog [self #^ int xAnalogValue]
    None)
  (defn leftAnalog [self #^ int xAnalogValue]
    None)
  (defn rightTrigger [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent #^ int xAnalogValue]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn leftTrigger [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent #^ int xAnalogValue]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn onDestroyed [self #^ DestroyedEvent destroyedEvent]
    (import org.allbinary.game.combat.destroy.event.DestroyedEvent [DestroyedEvent])
    None)
  (defn getPickupBehavior [self]
    (import org.allbinary.game.layer.pickup.PickupBehavior [PickupBehavior])
    (return self.pickupBehavior))
  (defn setPickupBehavior [self #^ PickupBehavior pickupBehavior]
    (import org.allbinary.game.layer.pickup.PickupBehavior [PickupBehavior])
    (setv self.pickupBehavior pickupBehavior)
    None)
  (defn addPart [self #^ PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface]
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
    None)
  (defn setPartInterfaceArray [self #^ (get list PartInterface) partInterfaceArray]
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (setv self.partInterfaceArrayP partInterfaceArray)
    None)
  (defn getPartInterfaceArray [self]
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (return self.partInterfaceArrayP))
  (defn toStringAppend [self #^ StringMaker stringBuffer]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.pickup.PickupBehavior [PickupBehavior])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv positionStrings (PositionStrings.getInstance))
    (java_super_call (super) "toStringAppend" stringBuffer)
    (stringBuffer.append commonSeps.NEW_LINE)
    (setv groupInterfaceArray (self.getGroupInterface))
    (setv size (len groupInterfaceArray))
    (for [index (range 0 size)]
      (stringBuffer.append (str (get groupInterfaceArray index)))
      (stringBuffer.append commonSeps.COMMA))
    (setv pickupBehavior (self.getPickupBehavior))
    (when (is-not pickupBehavior None)
      (stringBuffer.append commonSeps.NEW_LINE)
      (stringBuffer.append (str pickupBehavior)))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append CollidableDestroyableDamageableLayer.READYFOREXPLOSION)
    (stringBuffer.appendboolean self.readyForExplosion)
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append self.commonStrings.INIT)
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append positionStrings.X_LABEL)
    (stringBuffer.appendint self.initX)
    (stringBuffer.append positionStrings.Y_LABEL)
    (stringBuffer.appendint self.initX)
    (stringBuffer.append positionStrings.Z_LABEL)
    (stringBuffer.appendint self.initZ)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (self.toStringAppend stringBuffer)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory import CollidableNeverCollideBehaviorFactory
; from org.allbinary.game.combat.destroy.event.DestroyedEvent import DestroyedEvent
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface import PickedUpLayerInterfaceFactoryInterface
; from org.allbinary.game.layer.pickup.PickupBehavior import PickupBehavior
; from org.allbinary.game.part.PartInterface import PartInterface
; from org.allbinary.game.part.PartInterfaceUtil import PartInterfaceUtil
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(defn _CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static CollidableDestroyableDamageableLayer "NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER" _CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER)

