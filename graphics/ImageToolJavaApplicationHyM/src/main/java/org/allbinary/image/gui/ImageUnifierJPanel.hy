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
; package org.allbinary.image.gui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.media.image.ImageProcessorInputCompositeInterface [ImageProcessorInputCompositeInterface])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] ImageUnifierJPanel [#* (java_bases JPanel ImageProcessorInputCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "imageStrings" None))
    (. (vars self) (setdefault "imagesRatioUtil" None))
    (. (vars self) (setdefault "imageProcessorInput" None))
    (. (vars self) (setdefault "icon" None))
    (. (vars self) (setdefault "imageUnifierProperties" None))
    (. (vars self) (setdefault "result" None))
    (. (vars self) (setdefault "isImageFillIn" False))
    (. (vars self) (setdefault "avgRatioJTextField" None))
    (. (vars self) (setdefault "cellHeightJTextField" None))
    (. (vars self) (setdefault "cellRatioJTextField" None))
    (. (vars self) (setdefault "cellWidthJTextField" None))
    (. (vars self) (setdefault "columnsJTextField" None))
    (. (vars self) (setdefault "downJButton" None))
    (. (vars self) (setdefault "fudgeItJButton" None))
    (. (vars self) (setdefault "imageJList" None))
    (. (vars self) (setdefault "jButton1" None))
    (. (vars self) (setdefault "jButton2" None))
    (. (vars self) (setdefault "jButtonOrder" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jLabel2" None))
    (. (vars self) (setdefault "jLabel3" None))
    (. (vars self) (setdefault "jLabel4" None))
    (. (vars self) (setdefault "jLabel5" None))
    (. (vars self) (setdefault "jLabel6" None))
    (. (vars self) (setdefault "jPanel1" None))
    (. (vars self) (setdefault "jScrollPane1" None))
    (. (vars self) (setdefault "jScrollPane2" None))
    (. (vars self) (setdefault "rowsJTextField" None))
    (. (vars self) (setdefault "upJButton" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.media.image.ImageStrings [ImageStrings])
    (import org.allbinary.media.image.ImagesRatioUtil [ImagesRatioUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.imageStrings (ImageStrings.getInstance))
    (setv self.imagesRatioUtil (ImagesRatioUtil.getInstance))
    (when (not-in "imageProcessorInput" (vars self))
      (setv self.imageProcessorInput None))
    (when (not-in "icon" (vars self))
      (setv self.icon None))
    (when (not-in "imageUnifierProperties" (vars self))
      (setv self.imageUnifierProperties None))
    (when (not-in "result" (vars self))
      (setv self.result None))
    (setv self.isImageFillIn True)
    (when (not-in "avgRatioJTextField" (vars self))
      (setv self.avgRatioJTextField None))
    (when (not-in "cellHeightJTextField" (vars self))
      (setv self.cellHeightJTextField None))
    (when (not-in "cellRatioJTextField" (vars self))
      (setv self.cellRatioJTextField None))
    (when (not-in "cellWidthJTextField" (vars self))
      (setv self.cellWidthJTextField None))
    (when (not-in "columnsJTextField" (vars self))
      (setv self.columnsJTextField None))
    (when (not-in "downJButton" (vars self))
      (setv self.downJButton None))
    (when (not-in "fudgeItJButton" (vars self))
      (setv self.fudgeItJButton None))
    (when (not-in "imageJList" (vars self))
      (setv self.imageJList None))
    (when (not-in "jButton1" (vars self))
      (setv self.jButton1 None))
    (when (not-in "jButton2" (vars self))
      (setv self.jButton2 None))
    (when (not-in "jButtonOrder" (vars self))
      (setv self.jButtonOrder None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jLabel2" (vars self))
      (setv self.jLabel2 None))
    (when (not-in "jLabel3" (vars self))
      (setv self.jLabel3 None))
    (when (not-in "jLabel4" (vars self))
      (setv self.jLabel4 None))
    (when (not-in "jLabel5" (vars self))
      (setv self.jLabel5 None))
    (when (not-in "jLabel6" (vars self))
      (setv self.jLabel6 None))
    (when (not-in "jPanel1" (vars self))
      (setv self.jPanel1 None))
    (when (not-in "jScrollPane1" (vars self))
      (setv self.jScrollPane1 None))
    (when (not-in "jScrollPane2" (vars self))
      (setv self.jScrollPane2 None))
    (when (not-in "rowsJTextField" (vars self))
      (setv self.rowsJTextField None))
    (when (not-in "upJButton" (vars self))
      (setv self.upJButton None))
    None)
  (defn __init__ [self #^ ImageProcessorInput imageProcessorInput]
    (__class__._java_defaults self)
    (import org.allbinary.media.image.ImageProcessorInput [ImageProcessorInput])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (self.setImageProcessorInput imageProcessorInput)
    None)
  (defn init [self]
    (import org.allbinary.image.gui.ImageIconUnique [ImageIconUnique])
    (import org.allbinary.media.image.ImageProcessorInput [ImageProcessorInput])
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (try
      (setv imageProcessorInput (self.getImageProcessorInput))
      (setv bufferedImageArray (imageProcessorInput.getBufferedImageArray))
      (setv self.icon (* [None] (len bufferedImageArray)))
      (setv defaultListModel (DefaultListModel))
      (for [index (range 0 (len bufferedImageArray))]
        (setv width (. (get bufferedImageArray index) (getWidth)))
        (setv height (. (get bufferedImageArray index) (getHeight)))
        (setv newWidth 52)
        (setv oldRatio (if height (/ width height) (java_fdiv width height)))
        (setv newHeight (java_d2i (if oldRatio (/ (float newWidth) oldRatio) (java_fdiv (float newWidth) oldRatio))))
        (setv iconBufferedImage (. (ImageUtil.getInstance) (createBufferedImage (get bufferedImageArray index) newWidth newHeight True)))
        (self.icon.__setitem__ index (ImageIconUnique iconBufferedImage index))
        (defaultListModel.addElement (get self.icon index)))
      (self.imageJList.setModel defaultListModel)
      (self.updateOnPropertiesChange)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))
    None)
  (defn updateImage_j0 [self]
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (try
      (setv bufferedImageArray (. (self.getImageProcessorInput) (getBufferedImageArray)))
      (setv tempBufferedImageArray (* [None] (len bufferedImageArray)))
      (for [index (range 0 (len bufferedImageArray))]
        (setv indexedImageIcon (. (self.imageJList.getModel) (getElementAt index)))
        (setv bufferedImage (. (ImageUtil.getInstance) (createBufferedImage (get bufferedImageArray (indexedImageIcon.getId)) (. (self.imageUnifierProperties.getImageUnifierCell) (getWidth)) (. (self.imageUnifierProperties.getImageUnifierCell) (getHeight)) False)))
        (setv (get tempBufferedImageArray index) bufferedImage))
      (setv totalImages (if (and (<= (setx _jw (* (self.imageUnifierProperties.getRows) (self.imageUnifierProperties.getColumns))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv averageRatio (self.imagesRatioUtil.getAverage tempBufferedImageArray totalImages))
      (setv averageRatioString (str (float averageRatio)))
      (when (> (len averageRatioString) 4)
        (setv averageRatioString (java_substring averageRatioString 0 4)))
      (self.avgRatioJTextField.setText averageRatioString)
      (self.fudgeItJButton.setEnabled False)
      (when (not (self.imagesRatioUtil.isEqual tempBufferedImageArray totalImages))
        (when self.isImageFillIn
          (self.fudgeItJButton.setEnabled True)))
      (self.updateImage tempBufferedImageArray)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "updateImage" e)))
    None)
  (defn updateImageWithFudgedImages [self]
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (try
      (setv bufferedImageArray (. (self.getImageProcessorInput) (getBufferedImageArray)))
      (setv tempBufferedImageArray (* [None] (len bufferedImageArray)))
      (for [index (range 0 (len bufferedImageArray))]
        (setv indexedImageIcon (. (self.imageJList.getModel) (getElementAt index)))
        (setv bufferedImage (. (ImageUtil.getInstance) (createBufferedImage (get bufferedImageArray (indexedImageIcon.getId)) (. (self.imageUnifierProperties.getImageUnifierCell) (getWidth)) (. (self.imageUnifierProperties.getImageUnifierCell) (getHeight)) False)))
        (setv (get tempBufferedImageArray index) bufferedImage))
      (setv totalImages (if (and (<= (setx _jw (* (self.imageUnifierProperties.getRows) (self.imageUnifierProperties.getColumns))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv averageRatio (self.imagesRatioUtil.getAverage tempBufferedImageArray totalImages))
      (setv fudgedBufferedImageArray (self.imagesRatioUtil.fudge tempBufferedImageArray totalImages averageRatio))
      (self.updateImage fudgedBufferedImageArray)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "updateImageWithFudgedImages" e)))
    None)
  (defn updateImage_j1 [self #^ (get list BufferedImage) tempBufferedImageArray]
    (import org.allbinary.media.image.ImageUnifierUtil [ImageUnifierUtil])
    (setv self.result (. (ImageUnifierUtil.getInstance) (getImage tempBufferedImageArray self.imageUnifierProperties)))
    (setv image (ImageIcon self.result))
    (setv label (JLabel image))
    (. (self.jScrollPane2.getViewport) (add label))
    (self.updateUI)
    None)
  (defn updateImage [self #* args]
    (setv implementation (__class__.__dict__.get (+ "updateImage_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (updateImage #* args))))
  (defn updateOnPropertiesChange [self]
    (import org.allbinary.media.image.ImageUnifierCell [ImageUnifierCell])
    (import org.allbinary.media.image.ImageUnifierProperties [ImageUnifierProperties])
    (when (and (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.rowsJTextField.getText))) 0) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.columnsJTextField.getText))) 0) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.cellWidthJTextField.getText))) 0) (> (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length (self.cellHeightJTextField.getText))) 0))
      (setv self.imageUnifierProperties (ImageUnifierProperties))
      (self.imageUnifierProperties.setRows (int (self.rowsJTextField.getText)))
      (self.imageUnifierProperties.setColumns (int (self.columnsJTextField.getText)))
      (setv imageUnifierCell (ImageUnifierCell (int (self.cellWidthJTextField.getText)) (int (self.cellHeightJTextField.getText))))
      (self.imageUnifierProperties.setImageUnifierCell imageUnifierCell)
      (setv cellRatio (java_fdiv (float (imageUnifierCell.getWidth)) (float (imageUnifierCell.getHeight))))
      (setv cellRatioString (str (float cellRatio)))
      (when (> (len cellRatioString) 4)
        (setv cellRatioString (java_substring cellRatioString 0 4)))
      (self.cellRatioJTextField.setText cellRatioString)
      (self.updateImage))
    None)
  (defn initComponents [self]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
    (setv self.jScrollPane1 (JScrollPane))
    (setv self.imageJList (JList))
    (setv self.jScrollPane2 (JScrollPane))
    (setv self.jPanel1 (JPanel))
    (setv self.jButton1 (JButton))
    (setv self.upJButton (JButton))
    (setv self.downJButton (JButton))
    (setv self.fudgeItJButton (JButton))
    (setv self.jLabel2 (JLabel))
    (setv self.columnsJTextField (JTextField))
    (setv self.jLabel1 (JLabel))
    (setv self.rowsJTextField (JTextField))
    (setv self.jLabel3 (JLabel))
    (setv self.cellWidthJTextField (JTextField))
    (setv self.jLabel4 (JLabel))
    (setv self.cellHeightJTextField (JTextField))
    (setv self.jLabel5 (JLabel))
    (setv self.cellRatioJTextField (JTextField))
    (setv self.jLabel6 (JLabel))
    (setv self.avgRatioJTextField (JTextField))
    (setv self.jButton2 (JButton))
    (setv self.jButtonOrder (JButton))
    (self.setMinimumSize (Dimension 500 375))
    (self.setPreferredSize (Dimension 0 0))
    (self.imageJList.setMinimumSize (Dimension 50 0))
    (self.jScrollPane1.setViewportView self.imageJList)
    (self.jButton1.setText "Save")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71869 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jButton1ActionPerformed") self _java_listener_owner) (jButton1ActionPerformed evt))
        None))
    (self.jButton1.addActionListener (_JavaListenerN71869))
    (self.upJButton.setText "Up")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72008 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "upJButtonActionPerformed") self _java_listener_owner) (upJButtonActionPerformed evt))
        None))
    (self.upJButton.addActionListener (_JavaListenerN72008))
    (self.downJButton.setText "Down")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72147 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "downJButtonActionPerformed") self _java_listener_owner) (downJButtonActionPerformed evt))
        None))
    (self.downJButton.addActionListener (_JavaListenerN72147))
    (self.fudgeItJButton.setText "Fudge It!")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72286 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "fudgeItJButtonActionPerformed") self _java_listener_owner) (fudgeItJButtonActionPerformed evt))
        None))
    (self.fudgeItJButton.addActionListener (_JavaListenerN72286))
    (self.jLabel2.setText "Columns:")
    (self.columnsJTextField.setText commonPhoneStrings.TWO)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72467 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "columnsJTextFieldActionPerformed") self _java_listener_owner) (columnsJTextFieldActionPerformed evt))
        None))
    (self.columnsJTextField.addActionListener (_JavaListenerN72467))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72576 [PropertyChangeListener]
      (defn propertyChange [self #^ PropertyChangeEvent evt]
        (. (if (hasattr self "columnsJTextFieldPropertyChange") self _java_listener_owner) (columnsJTextFieldPropertyChange evt))
        None))
    (self.columnsJTextField.addPropertyChangeListener (_JavaListenerN72576))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72685 [KeyAdapter]
      (defn keyPressed [self #^ KeyEvent evt]
        (. (if (hasattr self "columnsJTextFieldKeyPressed") self _java_listener_owner) (columnsJTextFieldKeyPressed evt))
        None)
      (defn keyTyped [self #^ KeyEvent evt]
        (. (if (hasattr self "columnsJTextFieldKeyTyped") self _java_listener_owner) (columnsJTextFieldKeyTyped evt))
        None))
    (self.columnsJTextField.addKeyListener (_JavaListenerN72685))
    (self.jLabel1.setText "Rows:")
    (self.rowsJTextField.setText commonPhoneStrings.TWO)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72934 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "rowsJTextFieldActionPerformed") self _java_listener_owner) (rowsJTextFieldActionPerformed evt))
        None))
    (self.rowsJTextField.addActionListener (_JavaListenerN72934))
    (self.jLabel3.setText "Cell Width:")
    (self.cellWidthJTextField.setText "200")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73103 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "cellWidthJTextFieldActionPerformed") self _java_listener_owner) (cellWidthJTextFieldActionPerformed evt))
        None))
    (self.cellWidthJTextField.addActionListener (_JavaListenerN73103))
    (self.jLabel4.setText "Cell Height:")
    (self.cellHeightJTextField.setText "150")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73272 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "cellHeightJTextFieldActionPerformed") self _java_listener_owner) (cellHeightJTextFieldActionPerformed evt))
        None))
    (self.cellHeightJTextField.addActionListener (_JavaListenerN73272))
    (self.jLabel5.setText "Cell Ratio:")
    (self.cellRatioJTextField.setEditable False)
    (self.jLabel6.setText "Avg Image Ratio:")
    (self.avgRatioJTextField.setEditable False)
    (self.jButton2.setText self.commonStrings.UPDATE)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73546 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jButton2ActionPerformed") self _java_listener_owner) (jButton2ActionPerformed evt))
        None))
    (self.jButton2.addActionListener (_JavaListenerN73546))
    (self.jButtonOrder.setText "Order")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73685 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jButtonOrderActionPerformed") self _java_listener_owner) (jButtonOrderActionPerformed evt))
        None))
    (self.jButtonOrder.addActionListener (_JavaListenerN73685))
    (setv jPanel1Layout (GroupLayout self.jPanel1))
    (self.jPanel1.setLayout jPanel1Layout)
    (jPanel1Layout.setHorizontalGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup GroupLayout.Alignment.TRAILING (. (jPanel1Layout.createSequentialGroup) (addContainerGap) (addGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.TRAILING) (addComponent self.jButton1 GroupLayout.DEFAULT_SIZE 151 32767) (addGroup (. (jPanel1Layout.createSequentialGroup) (addComponent self.upJButton GroupLayout.PREFERRED_SIZE 71 GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 10 32767) (addComponent self.downJButton GroupLayout.PREFERRED_SIZE 70 GroupLayout.PREFERRED_SIZE))) (addComponent self.fudgeItJButton GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addGroup GroupLayout.Alignment.LEADING (. (jPanel1Layout.createSequentialGroup) (addComponent self.jLabel3) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 99 GroupLayout.PREFERRED_SIZE))) (addGroup GroupLayout.Alignment.LEADING (. (jPanel1Layout.createSequentialGroup) (addComponent self.jLabel4) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 96 GroupLayout.PREFERRED_SIZE))) (addComponent self.avgRatioJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addComponent self.jLabel6 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addComponent self.cellRatioJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addComponent self.jLabel5 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addComponent self.cellHeightJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addComponent self.cellWidthJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addComponent self.jButton2 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 151 32767) (addGroup GroupLayout.Alignment.LEADING (. (jPanel1Layout.createSequentialGroup) (addGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.jLabel2) (addComponent self.jLabel1))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.rowsJTextField GroupLayout.DEFAULT_SIZE 103 32767) (addGroup (. (jPanel1Layout.createSequentialGroup) (addComponent self.columnsJTextField GroupLayout.DEFAULT_SIZE 102 32767) (addGap 1 1 1))))))) (addComponent self.jButtonOrder GroupLayout.DEFAULT_SIZE 151 32767))) (addContainerGap)))))
    (jPanel1Layout.setVerticalGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (jPanel1Layout.createSequentialGroup) (addContainerGap) (addComponent self.jButton1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.upJButton) (addComponent self.downJButton))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jButtonOrder) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.fudgeItJButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel2) (addComponent self.columnsJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.rowsJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jLabel3) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.cellWidthJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jLabel4) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.cellHeightJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jButton2) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jLabel5) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE 32767) (addComponent self.cellRatioJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addGap 7 7 7) (addComponent self.jLabel6) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.avgRatioJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addGap 66 66 66)))))
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jScrollPane1 GroupLayout.PREFERRED_SIZE 84 GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jPanel1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jScrollPane2 GroupLayout.DEFAULT_SIZE 527 32767)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup GroupLayout.Alignment.TRAILING (. (layout.createSequentialGroup) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.TRAILING) (addComponent self.jPanel1 GroupLayout.Alignment.LEADING 0 445 32767) (addComponent self.jScrollPane2 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 445 32767) (addComponent self.jScrollPane1 GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 445 32767))) (addContainerGap)))))
    None)
  (defn jButton2ActionPerformed [self #^ ActionEvent evt]
    (self.updateOnPropertiesChange)
    None)
  (defn columnsJTextFieldKeyPressed [self #^ KeyEvent evt]
    None)
  (defn columnsJTextFieldKeyTyped [self #^ KeyEvent evt]
    None)
  (defn columnsJTextFieldPropertyChange [self #^ PropertyChangeEvent evt]
    None)
  (defn fudgeItJButtonActionPerformed [self #^ ActionEvent evt]
    (self.updateImageWithFudgedImages)
    None)
  (defn cellHeightJTextFieldActionPerformed [self #^ ActionEvent evt]
    (self.updateOnPropertiesChange)
    None)
  (defn cellWidthJTextFieldActionPerformed [self #^ ActionEvent evt]
    (self.updateOnPropertiesChange)
    None)
  (defn columnsJTextFieldActionPerformed [self #^ ActionEvent evt]
    (self.updateOnPropertiesChange)
    None)
  (defn rowsJTextFieldActionPerformed [self #^ ActionEvent evt]
    (self.updateOnPropertiesChange)
    None)
  (defn jButton1ActionPerformed [self #^ ActionEvent evt]
    (import java.io.File [File])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.image.ImagePersistanceUtil [ImagePersistanceUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (try
      (setv fileArray (self.imageProcessorInput.getFiles))
      (setv file (get fileArray 0))
      (setv filePath (file.getAbsolutePath))
      (setv extensionIndex (filePath.find self.imageStrings.PNG_EXTENSION))
      (setv filePath (str (. (StringMaker) (append (java_substring filePath 0 extensionIndex)) (append (. (CommonSeps.getInstance) UNDERSCORE)) (appendint (self.imageUnifierProperties.getColumns)) (append "_By_") (appendint (self.imageUnifierProperties.getRows)) (append "_Unified") (append self.imageStrings.PNG_EXTENSION))))
      (self.logUtil.putF (+ "New File Path: " (if (is-not filePath None) filePath "null")) self (. (StringUtil.getInstance) EMPTY_STRING))
      (setv outputFile (File filePath))
      (. (ImagePersistanceUtil.getInstance) (saveWithBatik (FileWrapperUtil.wrapFile outputFile) self.result))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "jButton1ActionPerformed" e)))
    None)
  (defn downJButtonActionPerformed [self #^ ActionEvent evt]
    (setv index (self.imageJList.getSelectedIndex))
    (setv defaultListModel (self.imageJList.getModel))
    (when (and (>= index 0) (< (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (defaultListModel.size)))
      (setv indexedImageIcon (defaultListModel.remove index))
      (defaultListModel.insertElementAt indexedImageIcon (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.imageJList.setSelectedIndex (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.updateImage))
    None)
  (defn upJButtonActionPerformed [self #^ ActionEvent evt]
    (setv index (self.imageJList.getSelectedIndex))
    (when (> index 0)
      (setv defaultListModel (self.imageJList.getModel))
      (setv indexedImageIcon (defaultListModel.remove index))
      (defaultListModel.insertElementAt indexedImageIcon (if (and (<= (setx _jw (- index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.imageJList.setSelectedIndex (if (and (<= (setx _jw (- index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.updateImage))
    None)
  (defn jButtonOrderActionPerformed [self #^ ActionEvent evt]
    (setv defaultListModel (self.imageJList.getModel))
    (setv size (defaultListModel.size))
    (setv last (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (for [index (range last (- 0 1) (- 1))]
      (setv indexedImageIcon (defaultListModel.remove last))
      (defaultListModel.insertElementAt indexedImageIcon (if (and (<= (setx _jw (- last index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (when (> size 0)
      (self.imageJList.setSelectedIndex 0)
      (self.updateImage))
    None)
  (defn getImageProcessorInput [self]
    (import org.allbinary.media.image.ImageProcessorInput [ImageProcessorInput])
    (return self.imageProcessorInput))
  (defn setImageProcessorInput [self #^ ImageProcessorInput imageProcessorInput]
    (import org.allbinary.media.image.ImageProcessorInput [ImageProcessorInput])
    (setv self.imageProcessorInput imageProcessorInput)
    (self.init)
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from java.io.File import File
; from javax.swing.DefaultListModel import DefaultListModel
; from javax.swing.ImageIcon import ImageIcon
; from javax.swing.Icon import Icon
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.FileWrapperUtil import FileWrapperUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.image.ImagePersistanceUtil import ImagePersistanceUtil
; from org.allbinary.media.image.ImageProcessorInput import ImageProcessorInput
; from org.allbinary.media.image.ImageStrings import ImageStrings
; from org.allbinary.media.image.ImageUnifierCell import ImageUnifierCell
; from org.allbinary.media.image.ImageUnifierProperties import ImageUnifierProperties
; from org.allbinary.media.image.ImageUnifierUtil import ImageUnifierUtil
; from org.allbinary.media.image.ImageUtil import ImageUtil
; from org.allbinary.media.image.ImagesRatioUtil import ImagesRatioUtil
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from java.awt.event.KeyAdapter import KeyAdapter
; from java.awt.event.KeyEvent import KeyEvent
; from java.beans.PropertyChangeEvent import PropertyChangeEvent
; from java.beans.PropertyChangeListener import PropertyChangeListener
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JLabel import JLabel
; from javax.swing.JList import JList
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.JTextField import JTextField
; from javax.swing.LayoutStyle import LayoutStyle

