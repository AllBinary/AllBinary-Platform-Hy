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
; Java interface
(defclass AdvertisementInterface []
  (defn getArtist [self]
    (raise (NotImplementedError)))
  (defn getArtistLink [self]
    (raise (NotImplementedError)))
  (defn getTitle [self]
    (raise (NotImplementedError)))
  (defn getDateAdded [self]
    (raise (NotImplementedError)))
  (defn getDirectory [self]
    (raise (NotImplementedError)))
  (defn getFramedLink [self]
    (raise (NotImplementedError)))
  (defn getListPrice [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn getOurPrice [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn getRank [self]
    (raise (NotImplementedError)))
  (defn getImage [self]
    (import org.allbinary.business.advertisement.image.AdvertisementImageInterface [AdvertisementImageInterface])
    (raise (NotImplementedError)))
  (defn getProduct [self]
    (import org.allbinary.business.advertisement.product.AdvertisementProductInterface [AdvertisementProductInterface])
    (raise (NotImplementedError)))
  (defn getThumbnail [self]
    (import org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface [AdvertisementThumbnailInterface])
    (raise (NotImplementedError)))
  (defn getDisplayInBrowserContraintsInterface [self]
    (import org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface [DisplayInBrowserContraintsInterface])
    (raise (NotImplementedError)))
  (defn setArtist [self #^ str artist]
    (raise (NotImplementedError)))
  (defn setArtistLink [self #^ str artistLink]
    (raise (NotImplementedError)))
  (defn setTitle [self #^ str title]
    (raise (NotImplementedError)))
  (defn setDateAdded [self #^ str dateAdded]
    (raise (NotImplementedError)))
  (defn setDirectory [self #^ str directory]
    (raise (NotImplementedError)))
  (defn setFramedLink [self #^ str framedLink]
    (raise (NotImplementedError)))
  (defn setRank [self #^ int rank]
    (raise (NotImplementedError)))
  (defn setImage [self #^ AdvertisementImageInterface AdvertisementImageInterface]
    (import org.allbinary.business.advertisement.image.AdvertisementImageInterface [AdvertisementImageInterface])
    (raise (NotImplementedError)))
  (defn setProduct [self #^ AdvertisementProductInterface AdvertisementProductInterface]
    (import org.allbinary.business.advertisement.product.AdvertisementProductInterface [AdvertisementProductInterface])
    (raise (NotImplementedError)))
  (defn setThumbnail [self #^ AdvertisementThumbnailInterface AdvertisementThumbnailInterface]
    (import org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface [AdvertisementThumbnailInterface])
    (raise (NotImplementedError))))

; from org.allbinary.business.advertisement.image.AdvertisementImageInterface import AdvertisementImageInterface
; from org.allbinary.business.advertisement.product.AdvertisementProductInterface import AdvertisementProductInterface
; from org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface import AdvertisementThumbnailInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface import DisplayInBrowserContraintsInterface

