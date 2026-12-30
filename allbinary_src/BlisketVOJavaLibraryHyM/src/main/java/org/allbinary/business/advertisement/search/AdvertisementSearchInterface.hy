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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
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
  (defn setCategory [self #^ AdvertisementCategoryInterface advertisementCategoryInterface]
    (import org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface [AdvertisementCategoryInterface])
    (raise (NotImplementedError)))
  (defn setSizeConstraints [self #^ TwoDimensionalConstraintInterface twoDimensionConstraintsInterface]
    (import org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface [TwoDimensionalConstraintInterface])
    (raise (NotImplementedError)))
  (defn setPricingConstraints [self #^ PriceConstraintInterface priceConstraintInterface]
    (import org.allbinary.logic.control.contraints.price.PriceConstraintInterface [PriceConstraintInterface])
    (raise (NotImplementedError)))
  (defn setPageNumber [self #^ int pageNumber]
    (raise (NotImplementedError)))
  (defn setProductsPerPage [self #^ int productsPerPage]
    (raise (NotImplementedError)))
  (defn setSearchParams [self #^ HashMap columnAndKeywordHashMap]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.advertisement.search.category.AdvertisementCategoryInterface import AdvertisementCategoryInterface
; from org.allbinary.business.advertisement.search.website.AdvertisementWebsiteInterface import AdvertisementWebsiteInterface
; from org.allbinary.logic.control.contraints.price.PriceConstraintInterface import PriceConstraintInterface
; from org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface import TwoDimensionalConstraintInterface

