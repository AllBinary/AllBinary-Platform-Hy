; Generated Code Do Not Modify
; package org.allbinary.game.layer.drop
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlacedLayerFactory []
  (setv #^ PlacedLayerFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.list_ (BasicArrayListD))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn clear [self]
    (self.list_.clear)
    None)
  (defn [staticmethod] getInstance []
    (return PlacedLayerFactory.instance))
  (defn getSize [self]
    (return (self.list_.size)))
  (defn getRandomInstance [self]
    (import org.allbinary.layer.AllBinaryLayerFactoryInterface [AllBinaryLayerFactoryInterface])
    (return (self.basicArrayListUtil.getRandom self.list_)))
  (defn add [self layerInterfaceFactoryInterface]
    (import org.allbinary.layer.AllBinaryLayerFactoryInterface [AllBinaryLayerFactoryInterface])
    (self.list_.add layerInterfaceFactoryInterface)
    None))

; from org.allbinary.layer.AllBinaryLayerFactoryInterface import AllBinaryLayerFactoryInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _PlacedLayerFactory_instance []
  (return (PlacedLayerFactory)))

(lazy_static PlacedLayerFactory "instance" _PlacedLayerFactory_instance)

