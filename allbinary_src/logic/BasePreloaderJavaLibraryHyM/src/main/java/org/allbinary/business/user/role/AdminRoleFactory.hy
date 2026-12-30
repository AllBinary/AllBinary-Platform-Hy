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
; package org.allbinary.business.user.role
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AdminRoleFactory []
  (setv #^ AdminRoleFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.adminRoles (BasicArrayListD))
    (setv self.storeAdminRoles (BasicArrayListD))
    (setv self.storeManagementRoles (BasicArrayListD))
    (setv self.productManagementRoles (BasicArrayListD))
    (setv self.reviewManagementRoles (BasicArrayListD))
    (setv self.customerManagementRoles (BasicArrayListD))
    (setv self.workflowManagementRoles (BasicArrayListD))
    (setv self.orderManagementRoles (BasicArrayListD))
    (setv self.adjusterManagementRoles (BasicArrayListD))
    (setv self.shippingManagementRoles (BasicArrayListD))
    (setv self.webManagementRoles (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return AdminRoleFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.business.user.role.BasicUserRoleFactory [BasicUserRoleFactory])
    (__class__._init_fields self)
    (setv basicUserRoleFactory (BasicUserRoleFactory.getInstance))
    (self.adminRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.storeAdminRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.storeAdminRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.storeManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.storeManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.storeManagementRoles.add basicUserRoleFactory.CUSTOMERMANAGER)
    (self.storeManagementRoles.add basicUserRoleFactory.ADJUSTER)
    (self.storeManagementRoles.add basicUserRoleFactory.PRODUCTMANAGER)
    (self.storeManagementRoles.add basicUserRoleFactory.REVIEWER)
    (self.storeManagementRoles.add basicUserRoleFactory.SHIPPING)
    (self.productManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.productManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.productManagementRoles.add basicUserRoleFactory.PRODUCTMANAGER)
    (self.reviewManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.reviewManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.reviewManagementRoles.add basicUserRoleFactory.REVIEWER)
    (self.customerManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.customerManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.customerManagementRoles.add basicUserRoleFactory.CUSTOMERMANAGER)
    (self.workflowManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.workflowManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.workflowManagementRoles.add basicUserRoleFactory.WORKFLOWEDITOR)
    (self.orderManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.orderManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.adjusterManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.adjusterManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.adjusterManagementRoles.add basicUserRoleFactory.ADJUSTER)
    (self.shippingManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.shippingManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.shippingManagementRoles.add basicUserRoleFactory.SHIPPING)
    (self.webManagementRoles.add basicUserRoleFactory.ADMINISTRATOR)
    (self.webManagementRoles.add basicUserRoleFactory.STOREMANAGER)
    (self.webManagementRoles.add basicUserRoleFactory.WEBMANAGER)
    (self.webManagementRoles.add basicUserRoleFactory.WORKFLOWEDITOR)
    (self.webManagementRoles.add basicUserRoleFactory.VIEWEDITOR)
    None)
  (defn getProductManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.productManagementRoles))
  (defn getAdminRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.adminRoles))
  (defn getStoreAdminRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.storeAdminRoles))
  (defn getStoreManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.storeManagementRoles))
  (defn getReviewManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.reviewManagementRoles))
  (defn getCustomerManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.customerManagementRoles))
  (defn getWorkflowManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.workflowManagementRoles))
  (defn getWebManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.webManagementRoles))
  (defn getShippingManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.shippingManagementRoles))
  (defn getAdjusterManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.adjusterManagementRoles))
  (defn getOrderManagementRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.orderManagementRoles)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _AdminRoleFactory_instance []
  (return (AdminRoleFactory)))

(lazy_static AdminRoleFactory "instance" _AdminRoleFactory_instance)

