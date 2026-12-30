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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.advertisement.AdvertisementInterface [AdvertisementInterface])
(defclass Advertisement [AdvertisementInterface]
  (defn _init_fields [self]
    (when (not-in "artist" (vars self))
      (setv self.artist None))
    (when (not-in "artistLink" (vars self))
      (setv self.artistLink None))
    (when (not-in "title" (vars self))
      (setv self.title None))
    (when (not-in "dateAdded" (vars self))
      (setv self.dateAdded None))
    (when (not-in "directory" (vars self))
      (setv self.directory None))
    (when (not-in "framedLink" (vars self))
      (setv self.framedLink None))
    (when (not-in "rank" (vars self))
      (setv self.rank 0))
    (when (not-in "listPrice" (vars self))
      (setv self.listPrice None))
    (when (not-in "ourPrice" (vars self))
      (setv self.ourPrice None))
    (when (not-in "image" (vars self))
      (setv self.image None))
    (when (not-in "product" (vars self))
      (setv self.product None))
    (when (not-in "thumbnail" (vars self))
      (setv self.thumbnail None))
    (when (not-in "displayInBrowserContraintsInterface" (vars self))
      (setv self.displayInBrowserContraintsInterface None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (setv self.displayInBrowserContraintsInterface None)
    None)
  (defn getArtist [self]
    (return self.artist))
  (defn setArtist [self #^ str artist]
    (setv self.artist artist)
    None)
  (defn getArtistLink [self]
    (return self.artistLink))
  (defn setArtistLink [self #^ str artistLink]
    (setv self.artistLink artistLink)
    None)
  (defn getTitle [self]
    (return self.title))
  (defn setTitle [self #^ str title]
    (setv self.title title)
    None)
  (defn getDateAdded [self]
    (return self.dateAdded))
  (defn setDateAdded [self #^ str dateAdded]
    (setv self.dateAdded dateAdded)
    None)
  (defn getDirectory [self]
    (return self.directory))
  (defn setDirectory [self #^ str directory]
    (setv self.directory directory)
    None)
  (defn getFramedLink [self]
    (return self.framedLink))
  (defn setFramedLink [self #^ str framedLink]
    (setv self.framedLink framedLink)
    None)
  (defn getListPrice [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.listPrice))
  (defn setListPrice [self #^ Money listPrice]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv self.listPrice listPrice)
    None)
  (defn getOurPrice [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.ourPrice))
  (defn setOurPrice [self #^ Money ourPrice]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv self.ourPrice ourPrice)
    None)
  (defn getRank [self]
    (return self.rank))
  (defn setRank [self #^ int rank]
    (setv self.rank rank)
    None)
  (defn getImage [self]
    (import org.allbinary.business.advertisement.image.AdvertisementImageInterface [AdvertisementImageInterface])
    (return self.image))
  (defn setImage [self #^ AdvertisementImageInterface image]
    (import org.allbinary.business.advertisement.image.AdvertisementImageInterface [AdvertisementImageInterface])
    (setv self.image image)
    None)
  (defn getProduct [self]
    (import org.allbinary.business.advertisement.product.AdvertisementProductInterface [AdvertisementProductInterface])
    (return self.product))
  (defn setProduct [self #^ AdvertisementProductInterface product]
    (import org.allbinary.business.advertisement.product.AdvertisementProductInterface [AdvertisementProductInterface])
    (setv self.product product)
    None)
  (defn getThumbnail [self]
    (import org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface [AdvertisementThumbnailInterface])
    (return self.thumbnail))
  (defn setThumbnail [self #^ AdvertisementThumbnailInterface thumbnail]
    (import org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface [AdvertisementThumbnailInterface])
    (setv self.thumbnail thumbnail)
    None)
  (defn getDisplayInBrowserContraintsInterface [self]
    (import org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface [DisplayInBrowserContraintsInterface])
    (return self.displayInBrowserContraintsInterface)))

; from org.allbinary.business.advertisement.image.AdvertisementImageInterface import AdvertisementImageInterface
; from org.allbinary.business.advertisement.product.AdvertisementProductInterface import AdvertisementProductInterface
; from org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface import AdvertisementThumbnailInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface import DisplayInBrowserContraintsInterface

