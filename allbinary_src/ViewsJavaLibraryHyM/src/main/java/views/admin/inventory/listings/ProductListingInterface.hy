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
; package views.admin.inventory.listings
; Java interface
(import __future__ [annotations])
(defclass ProductListingInterface []
  (defn generateAll_j0 [self]
    (raise (NotImplementedError)))
  (defn generateAll_j1 [self storeName]
    (raise (NotImplementedError)))
  (defn generateAll [self #* args]
    (setv implementation (__class__.__dict__.get (+ "generateAll_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (generateAll #* args)))))


