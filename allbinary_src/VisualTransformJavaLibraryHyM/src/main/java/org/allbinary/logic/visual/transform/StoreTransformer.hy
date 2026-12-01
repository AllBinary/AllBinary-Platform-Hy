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
; package org.allbinary.logic.visual.transform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.visual.transform.BasicTransformer [BasicTransformer])
(defclass [java_inherited_overloads] StoreTransformer [BasicTransformer]
  (defn __init__ [self abeClientInformation transformInfoInterface]
    (import org.allbinary.data.tree.dom.BasicUriResolver [BasicUriResolver])
    (import org.allbinary.data.tree.dom.StoreUriResolver [StoreUriResolver])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ abeClientInformation transformInfoInterface))
    (self.setURIResolver (StoreUriResolver (self.getTransformInfoInterface) (self.getURIResolver)))
    None))

; from javax.xml.transform.URIResolver import URIResolver
; from org.allbinary.data.tree.dom.BasicUriResolver import BasicUriResolver
; from org.allbinary.data.tree.dom.StoreUriResolver import StoreUriResolver
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface

