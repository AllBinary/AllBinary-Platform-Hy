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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.taghelpers.ModifyTable [ModifyTable])
(defclass [java_inherited_overloads] WorkFlowRequestHelper [ModifyTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "workFlowInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "workFlowInterface" (vars self))
      (setv self.workFlowInterface None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.control.workflow.NewWorkFlowFactory [NewWorkFlowFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.workFlowInterface (. (NewWorkFlowFactory.getInstance) (getInstance self.abeClientInformation hashMap pageContext)))
    None)
  (defn delete [self]
    (import org.allbinary.data.tables.workflow.WorkFlowEntityFactory [WorkFlowEntityFactory])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringUtil (StringUtil.getInstance))
      (. (WorkFlowEntityFactory.getInstance) (create2) (delete (self.workFlowInterface.getName) stringUtil.EMPTY_STRING))
      (setv success (+ "Successfully Removed the workflow with " (if (is-not (setx _js (. (WorkFlowData.getInstance) NAME)) None) _js "null") "= " (if (is-not (setx _js (self.workFlowInterface.getName)) None) _js "null") " from "))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return success)
      (except [e Exception]
        (try
          (setv error (+ "Failed to remove workflow with " (if (is-not (setx _js (. (WorkFlowData.getInstance) NAME)) None) _js "null") "= " (if (is-not (setx _js (self.workFlowInterface.getName)) None) _js "null") " from "))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
            (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
          (raise (Exception e))
          (except [e2 Exception]
            (setv error "Failed to get data from workflowinterface to set error string")
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
              (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e2))
            (return error)))))
    None)
  (defn insert [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "New User Successfully added to the Users Table")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "add()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add User")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "add()" e))
        (return error)))
    None)
  (defn update [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Updated WorkFlow Successfully")
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "update()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to update WorkFlow")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.data.tables.workflow.WorkFlowEntityFactory import WorkFlowEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.workflow.NewWorkFlowFactory import NewWorkFlowFactory
; from org.allbinary.logic.control.workflow.WorkFlowData import WorkFlowData
; from org.allbinary.logic.control.workflow.WorkFlowInterface import WorkFlowInterface
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

