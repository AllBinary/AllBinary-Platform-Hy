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
; Java interface
(import __future__ [annotations])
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
  (defn setArtist [self artist]
    (raise (NotImplementedError)))
  (defn setArtistLink [self artistLink]
    (raise (NotImplementedError)))
  (defn setTitle [self title]
    (raise (NotImplementedError)))
  (defn setDateAdded [self dateAdded]
    (raise (NotImplementedError)))
  (defn setDirectory [self directory]
    (raise (NotImplementedError)))
  (defn setFramedLink [self framedLink]
    (raise (NotImplementedError)))
  (defn setRank [self rank]
    (raise (NotImplementedError)))
  (defn setImage [self AdvertisementImageInterface]
    (import org.allbinary.business.advertisement.image.AdvertisementImageInterface [AdvertisementImageInterface])
    (raise (NotImplementedError)))
  (defn setProduct [self AdvertisementProductInterface]
    (import org.allbinary.business.advertisement.product.AdvertisementProductInterface [AdvertisementProductInterface])
    (raise (NotImplementedError)))
  (defn setThumbnail [self AdvertisementThumbnailInterface]
    (import org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface [AdvertisementThumbnailInterface])
    (raise (NotImplementedError))))

; from org.allbinary.business.advertisement.image.AdvertisementImageInterface import AdvertisementImageInterface
; from org.allbinary.business.advertisement.product.AdvertisementProductInterface import AdvertisementProductInterface
; from org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface import AdvertisementThumbnailInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface import DisplayInBrowserContraintsInterface

