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
; package org.allbinary.game.layer.unit
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface [ItemArraySingletonFactoryInterface])
(defclass UnitItemArrayFactory [ItemArraySingletonFactoryInterface]
  (setv #^ (get list ABCustomItem) ITEMS None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    (when (not-in "resources" (vars self))
      (setv self.resources None))
    None)
  (defn __init__ [self #^ (get list BasicGameResources) resources]
    (import org.allbinary.game.layer.resources.BasicGameResources [BasicGameResources])
    (__class__._init_fields self)
    (setv self.resources resources)
    None)
  (defn createFlagItem [self #^ FlagGameResources flagResources #^ LayerInterfaceFactoryInterface layerInterfaceFactoryInterface]
    (import org.allbinary.game.layer.waypoint.FlagGameResources [FlagGameResources])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.layer.LayerInterfaceFactoryInterface [LayerInterfaceFactoryInterface])
    (setv name flagResources.NAME)
    (setv index (name.find self.commonSeps.SPACE))
    (when (>= index 0)
      (setv name (java_substring name index)))
    (return (self.createNamedFlagItem flagResources name layerInterfaceFactoryInterface)))
  (defn createNamedFlagItem [self #^ FlagGameResources flagResources #^ str name #^ LayerInterfaceFactoryInterface layerInterfaceFactoryInterface]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.ImageItem [ImageItem])
    (import org.allbinary.game.layer.RTSGameStrings [RTSGameStrings])
    (import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem [LayerInterfaceFactoryImageItem])
    (import org.allbinary.game.layer.item.RTSLayerTextAnimation [RTSLayerTextAnimation])
    (import org.allbinary.game.layer.waypoint.FlagGameResources [FlagGameResources])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.image.ImageCache [ImageCache])
    (import org.allbinary.layer.LayerInterfaceFactoryInterface [LayerInterfaceFactoryInterface])
    (setv IMAGE_CACHE (GameFeatureImageCacheFactory.getInstance))
    (setv image (IMAGE_CACHE.getWithKey flagResources.RESOURCE_ICON))
    (setv item (LayerInterfaceFactoryImageItem name image ImageItem.LAYOUT_DEFAULT flagResources.NAME self.basicColor [(RTSLayerTextAnimation (. (RTSGameStrings.getInstance) DRAGGABLE) image)] layerInterfaceFactoryInterface))
    (return item))
  (defn getItems [self]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return UnitItemArrayFactory.ITEMS))
  (defn getResources [self]
    (import org.allbinary.game.layer.resources.BasicGameResources [BasicGameResources])
    (return self.resources))
  (defn indexOf [self #^ BasicGameResources basicGameResources]
    (import org.allbinary.game.layer.resources.BasicGameResources [BasicGameResources])
    (for [index (range (if (and (<= (setx _jw (- (len self.resources) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (is (get self.resources index) basicGameResources)
        (return index)))
    (return (- 1))))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.ImageItem import ImageItem
; from org.allbinary.game.layer.RTSGameStrings import RTSGameStrings
; from org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem import LayerInterfaceFactoryImageItem
; from org.allbinary.game.layer.item.RTSLayerTextAnimation import RTSLayerTextAnimation
; from org.allbinary.game.layer.resources.BasicGameResources import BasicGameResources
; from org.allbinary.game.layer.waypoint.FlagGameResources import FlagGameResources
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.form.item.CustomItemUtil import CustomItemUtil
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.layer.LayerInterfaceFactoryInterface import LayerInterfaceFactoryInterface
(defn _UnitItemArrayFactory_ITEMS []
  (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
  (import org.allbinary.graphics.form.item.CustomItemUtil [CustomItemUtil])
  (return (. (CustomItemUtil.getInstance) CUSTOM_ITEM_ARRAY)))

(lazy_static UnitItemArrayFactory "ITEMS" _UnitItemArrayFactory_ITEMS)

