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
; package views.generic.inventory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InventoryColumnUtil []
  (setv #^ InventoryColumnUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return InventoryColumnUtil.instance))
  (defn getColumnWhereLike [self inventoryEntity category column]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (self.logUtil.putF (+ "Start Category: " category) self "getKeywords")
    (setv keywords (BasicArrayListD))
    (setv vectorOfHashMaps (inventoryEntity.getAllRows))
    (setv size (vectorOfHashMaps.size))
    (for [index (range 0 size)]
      (setv hashMap (vectorOfHashMaps.get index))
      (setv categoryName (hashMap.get self.basicItemData.CATEGORY))
      (when (and (not (. (StringValidationUtil.getInstance) (isEmpty categoryName))) (categoryName.startswith category))
        (keywords.add (hashMap.get column))))
    (return keywords)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
(defn _InventoryColumnUtil_instance []
  (return (InventoryColumnUtil)))

(lazy_static InventoryColumnUtil "instance" _InventoryColumnUtil_instance)

