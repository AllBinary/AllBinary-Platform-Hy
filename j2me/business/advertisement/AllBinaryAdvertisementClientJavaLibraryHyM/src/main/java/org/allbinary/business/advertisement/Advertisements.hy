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
; package org.allbinary.business.advertisement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass Advertisements []
  (defn _init_fields [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.bannerList (BasicArrayListD))
    (setv self.pageList (BasicArrayListD))
    (setv self.myRandomFactory (MyRandomFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn addPage [self #^ AdvertisementProcessorInterface advertisementProcessorInterface]
    (when (not (self.pageList.contains advertisementProcessorInterface))
      (self.pageList.add advertisementProcessorInterface))
    None)
  (defn startRandomPage [self]
    (setv size (self.pageList.size))
    (when (> size 0)
      (setv random (self.myRandomFactory.getAbsoluteNextInt size))
      (setv advertisementProcessorInterface (get self.pageList.objectArray random))
      (advertisementProcessorInterface.start))
    None)
  (defn processRandomPage [self]
    (import org.allbinary.logic.system.security.licensing.LockedUtil [LockedUtil])
    (when (java_predicate (LockedUtil.getInstance) "isLocked")
      (setv size (self.pageList.size))
      (when (> size 0)
        (setv random (self.myRandomFactory.getAbsoluteNextInt size))
        (setv advertisementProcessorInterface (get self.pageList.objectArray random))
        (advertisementProcessorInterface.process)))
    None)
  (defn stopAllPage [self]
    (setv index (self.pageList.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv advertisementProcessorInterface (get self.pageList.objectArray index))
      (advertisementProcessorInterface.stop))
    None)
  (defn addBanner [self #^ AdvertisementProcessorInterface advertisementProcessorInterface]
    (when (not (self.bannerList.contains advertisementProcessorInterface))
      (self.bannerList.add advertisementProcessorInterface))
    None)
  (defn startAll [self]
    (setv index (self.bannerList.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv advertisementProcessorInterface (get self.bannerList.objectArray index))
      (advertisementProcessorInterface.start))
    None)
  (defn stopAllBanner [self]
    (setv index (self.bannerList.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv advertisementProcessorInterface (get self.bannerList.objectArray index))
      (advertisementProcessorInterface.stop))
    None)
  (defn getBanner [self #^ int index]
    (setv advertisementProcessorInterface (get self.bannerList.objectArray index))
    (return advertisementProcessorInterface))
  (defn stopAll [self]
    (self.stopAllBanner)
    (self.stopAllPage)
    None))

; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.logic.system.security.licensing.LockedUtil import LockedUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

