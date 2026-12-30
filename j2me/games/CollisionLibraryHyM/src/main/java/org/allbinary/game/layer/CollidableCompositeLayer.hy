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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.collision.CollidableInterfaceCompositeInterface [CollidableInterfaceCompositeInterface])
(import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
(defclass [java_inherited_overloads] CollidableCompositeLayer [#* (java_bases AllBinaryGameLayer CollidableInterfaceCompositeInterface)]
  (setv #^ object NULL_COLLIDABLE_COMPOSITE_LAYER None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "collidableInferface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory [CollidableNeverCollideBehaviorFactory])
    (setv self.collidableInferface (. (CollidableNeverCollideBehaviorFactory.getInstance) (createBehavior)))
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory [CollidableNeverCollideBehaviorFactory])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER (. (NullUtil.getInstance) NULL_OBJECT))
      (setv CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER (CollidableCompositeLayer (. (StringUtil.getInstance) EMPTY_STRING) RectangleFactory.SINGLETON ViewPositionBase.NULL_VIEW_POSITION (CollidableNeverCollideBehaviorFactory.getInstance))))
    (return CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER))
  (defn __init__ [self #^ str name #^ Rectangle layerInfo #^ ViewPositionBase viewPosition #^ CollidableBaseBehaviorFactory collidableBaseBehaviorFactory]
    (__class__._java_defaults self)
    (import org.allbinary.game.collision.CollidableBaseBehaviorFactory [CollidableBaseBehaviorFactory])
    (import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory [CollidableNeverCollideBehaviorFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ name layerInfo viewPosition))
    (__class__._init_fields self)
    (when (is-not collidableBaseBehaviorFactory (CollidableNeverCollideBehaviorFactory.getInstance))
      (self.setCollidableInferface (collidableBaseBehaviorFactory.createBehavior)))
    None)
  (defn getArtificialIntelligenceInterface [self]
    (import org.allbinary.ai.ArtificialIntelligence [ArtificialIntelligence])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    (return (ArtificialIntelligence.getInstance)))
  (defn getCollidableInferface [self]
    (import org.allbinary.game.collision.CollidableBaseBehavior [CollidableBaseBehavior])
    (return self.collidableInferface))
  (defn setCollidableInferface [self #^ CollidableBaseBehavior collidableInferface]
    (import org.allbinary.game.collision.CollidableBaseBehavior [CollidableBaseBehavior])
    (setv self.collidableInferface collidableInferface)
    None)
  (defn implmentsCollidableInterface [self]
    (return True))
  (defn toStringAppend [self #^ StringMaker stringBuffer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (java_super_call (super) "toStringAppend" stringBuffer)
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append (str (self.getCollidableInferface)))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (self.toStringAppend stringBuffer)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.ai.ArtificialIntelligence import ArtificialIntelligence
; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.collision.CollidableBaseBehavior import CollidableBaseBehavior
; from org.allbinary.game.collision.CollidableBaseBehaviorFactory import CollidableBaseBehaviorFactory
; from org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory import CollidableNeverCollideBehaviorFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
; from org.allbinary.logic.NullUtil import NullUtil
(defn _CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYER []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static CollidableCompositeLayer "NULL_COLLIDABLE_COMPOSITE_LAYER" _CollidableCompositeLayer_NULL_COLLIDABLE_COMPOSITE_LAYER)

