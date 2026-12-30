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
(defclass UserRoleFactory []
  (setv #^ UserRoleFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.modules.UserFactory [UserFactory])
    (import org.allbinary.business.user.modules.admin.AdminUserFactory [AdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.StoreAdminUserFactory [StoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory [CustomerStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUserFactory [OrderStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory [AdjustOrderStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory [ReviewOrderStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUserFactory [ShipOrderStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUserFactory [PaymentStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory [ProductStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUserFactory [WebStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory [ViewEditorWebStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUserFactory [WizardWebStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory [WorkflowEditorWebStoreAdminUserFactory])
    (import org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory [SubscriberUserFactory])
    (import org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory [WholesaleUserFactory])
    (setv self.basicUserRoleFactory (BasicUserRoleFactory.getInstance))
    (setv self.INSTALLER (UserRoleB self.basicUserRoleFactory.INSTALLER None))
    (setv self.ADMINISTRATOR (UserRoleB self.basicUserRoleFactory.ADMINISTRATOR (AdminUserFactory)))
    (setv self.CUSTOMER (UserRoleB self.basicUserRoleFactory.CUSTOMER (UserFactory)))
    (setv self.SUBSCRIBERCUSTOMER (UserRoleB self.basicUserRoleFactory.SUBSCRIBERCUSTOMER (SubscriberUserFactory)))
    (setv self.WHOLESALECUSTOMER (UserRoleB self.basicUserRoleFactory.WHOLESALECUSTOMER (WholesaleUserFactory)))
    (setv self.STOREMANAGER (UserRoleB self.basicUserRoleFactory.STOREMANAGER (StoreAdminUserFactory)))
    (setv self.PRODUCTMANAGER (UserRoleB self.basicUserRoleFactory.PRODUCTMANAGER (ProductStoreAdminUserFactory)))
    (setv self.CUSTOMERMANAGER (UserRoleB self.basicUserRoleFactory.CUSTOMERMANAGER (CustomerStoreAdminUserFactory)))
    (setv self.PAYMENTMANAGER (UserRoleB self.basicUserRoleFactory.PAYMENTMANAGER (PaymentStoreAdminUserFactory)))
    (setv self.ORDERMANAGER (UserRoleB self.basicUserRoleFactory.ORDERMANAGER (OrderStoreAdminUserFactory)))
    (setv self.WEBMANAGER (UserRoleB self.basicUserRoleFactory.WEBMANAGER (WebStoreAdminUserFactory)))
    (setv self.REVIEWER (UserRoleB self.basicUserRoleFactory.REVIEWER (ReviewOrderStoreAdminUserFactory)))
    (setv self.SHIPPING (UserRoleB self.basicUserRoleFactory.SHIPPING (ShipOrderStoreAdminUserFactory)))
    (setv self.ADJUSTER (UserRoleB self.basicUserRoleFactory.ADJUSTER (AdjustOrderStoreAdminUserFactory)))
    (setv self.WORKFLOWEDITOR (UserRoleB self.basicUserRoleFactory.WORKFLOWEDITOR (WorkflowEditorWebStoreAdminUserFactory)))
    (setv self.WIZARD (UserRoleB self.basicUserRoleFactory.WIZARD (WizardWebStoreAdminUserFactory)))
    (setv self.VIEWEDITOR (UserRoleB self.basicUserRoleFactory.VIEWEDITOR (ViewEditorWebStoreAdminUserFactory)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return UserRoleFactory.instance)))

; from org.allbinary.business.user.modules.UserFactory import UserFactory
; from org.allbinary.business.user.modules.admin.AdminUserFactory import AdminUserFactory
; from org.allbinary.business.user.modules.admin.store.StoreAdminUserFactory import StoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory import CustomerStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUserFactory import OrderStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory import AdjustOrderStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory import ReviewOrderStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUserFactory import ShipOrderStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUserFactory import PaymentStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory import ProductStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUserFactory import WebStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory import ViewEditorWebStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUserFactory import WizardWebStoreAdminUserFactory
; from org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory import WorkflowEditorWebStoreAdminUserFactory
; from org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory import SubscriberUserFactory
; from org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory import WholesaleUserFactory
(import org.allbinary.business.user.role.BasicUserRoleFactory [BasicUserRoleFactory])
(import org.allbinary.business.user.role.UserRoleB [UserRoleB])
(defn _UserRoleFactory_instance []
  (return (UserRoleFactory)))

(lazy_static UserRoleFactory "instance" _UserRoleFactory_instance)

