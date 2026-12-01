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
; package org.allbinary.business.advertisement.search
; Java interface
(import __future__ [annotations])
(defclass AdvertisementSearchInterface []
  (defn getWebSite [self]
    (import org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface [AdvertisementWebsiteInterface])
    (raise (NotImplementedError)))
  (defn getCategory [self]
    (import org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface [AdvertisementCategoryInterface])
    (raise (NotImplementedError)))
  (defn getSizeConstraints [self]
    (import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface [TwoDimensionalConstraintInterface])
    (raise (NotImplementedError)))
  (defn getPricingConstraints [self]
    (import org.allbinary.logic.control.contraints.price.PriceConstraintInterface [PriceConstraintInterface])
    (raise (NotImplementedError)))
  (defn getPageNumber [self]
    (raise (NotImplementedError)))
  (defn getProductsPerPage [self]
    (raise (NotImplementedError)))
  (defn getSearchParams [self]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError)))
  (defn setCategory [self advertisementCategoryInterface]
    (import org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface [AdvertisementCategoryInterface])
    (raise (NotImplementedError)))
  (defn setSizeConstraints [self twoDimensionConstraintsInterface]
    (import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface [TwoDimensionalConstraintInterface])
    (raise (NotImplementedError)))
  (defn setPricingConstraints [self priceConstraintInterface]
    (import org.allbinary.logic.control.contraints.price.PriceConstraintInterface [PriceConstraintInterface])
    (raise (NotImplementedError)))
  (defn setPageNumber [self pageNumber]
    (raise (NotImplementedError)))
  (defn setProductsPerPage [self productsPerPage]
    (raise (NotImplementedError)))
  (defn setSearchParams [self columnAndKeywordHashMap]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface import AdvertisementCategoryInterface
; from org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface import AdvertisementWebsiteInterface
; from org.allbinary.logic.control.contraints.price.PriceConstraintInterface import PriceConstraintInterface
; from org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface import TwoDimensionalConstraintInterface

