% Generated Code Do Not Modify

jclass('JcImageUnifierJPanel', 'JcJPanel', ['JcImageProcessorInputCompositeInterface'], [f_logUtil = null, f_commonStrings = null, f_imageStrings = null, f_imagesRatioUtil = null, f_imageProcessorInput = null, f_icon = null, f_imageUnifierProperties = null, f_result = null, f_isImageFillIn = false, f_avgRatioJTextField = null, f_cellHeightJTextField = null, f_cellRatioJTextField = null, f_cellWidthJTextField = null, f_columnsJTextField = null, f_downJButton = null, f_fudgeItJButton = null, f_imageJList = null, f_jButton1 = null, f_jButton2 = null, f_jButtonOrder = null, f_jLabel1 = null, f_jLabel2 = null, f_jLabel3 = null, f_jLabel4 = null, f_jLabel5 = null, f_jLabel6 = null, f_jPanel1 = null, f_jScrollPane1 = null, f_jScrollPane2 = null, f_rowsJTextField = null, f_upJButton = null], [], 'org.allbinary.image.gui', class).

jmethod('JcImageUnifierJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcImageUnifierJPanel', s, jnew, [l_imageProcessorInput],
    [ret(alloc('JcImageUnifierJPanel', jinit_JcImageUnifierJPanel, [l_imageProcessorInput], false))]).

jmethod('JcImageUnifierJPanel', i, jinit_JcImageUnifierJPanel, [l_imageProcessorInput],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageStrings), scall('JcImageStrings', jm_getInstance, [])),
        set(fld(this, f_imagesRatioUtil), scall('JcImagesRatioUtil', jm_getInstance, [])),
        set(fld(this, f_isImageFillIn), true),
        do(send(this, jm_initComponents, [])),
        do(send(this, jm_setImageProcessorInput, [l_imageProcessorInput]))]).

    
jmethod('JcImageUnifierJPanel', i, jm_init, [],
    [nop,
        try([
            local(l_imageProcessorInput, send(this, jm_getImageProcessorInput, [])),
            local(l_bufferedImageArray, send(l_imageProcessorInput, jm_getBufferedImageArray, [])),
            set(fld(this, f_icon), newarr([alen(l_bufferedImageArray)], null)),
            local(l_defaultListModel, new('JcDefaultListModel', [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
                local(l_width, send(idx(l_bufferedImageArray, l_index), jm_getWidth, [])),
                local(l_height, send(idx(l_bufferedImageArray, l_index), jm_getHeight, [])),
                local(l_newWidth, 52),
                local(l_oldRatio, bin(d, div, l_width, l_height)),
                local(l_newHeight, conv(i, bin(d, div, conv(d, l_newWidth), l_oldRatio))),
                local(l_iconBufferedImage, send(scall('JcImageUtil', jm_getInstance, []), jm_createBufferedImage, [idx(l_bufferedImageArray, l_index), l_newWidth, l_newHeight, true])),
                set(idx(fld(this, f_icon), l_index), new('JcImageIconUnique', [l_iconBufferedImage, l_index])),
                do(send(l_defaultListModel, jm_addElement, [idx(fld(this, f_icon), l_index)]))]),
            do(send(fld(this, f_imageJList), jm_setModel, [l_defaultListModel])),
            do(send(this, jm_updateOnPropertiesChange, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e]))])], none)]).

    
jmethod('JcImageUnifierJPanel', i, jm_updateImage, [],
    [nop,
        try([
            local(l_bufferedImageArray, send(send(this, jm_getImageProcessorInput, []), jm_getBufferedImageArray, [])),
            local(l_tempBufferedImageArray, newarr([alen(l_bufferedImageArray)], null)),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
                local(l_indexedImageIcon, send(send(fld(this, f_imageJList), jm_getModel, []), jm_getElementAt, [l_index])),
                local(l_bufferedImage, send(scall('JcImageUtil', jm_getInstance, []), jm_createBufferedImage, [idx(l_bufferedImageArray, send(l_indexedImageIcon, jm_getId, [])), send(send(fld(this, f_imageUnifierProperties), jm_getImageUnifierCell, []), jm_getWidth, []), send(send(fld(this, f_imageUnifierProperties), jm_getImageUnifierCell, []), jm_getHeight, []), false])),
                set(idx(l_tempBufferedImageArray, l_index), l_bufferedImage)]),
            local(l_totalImages, bin(i, mul, send(fld(this, f_imageUnifierProperties), jm_getRows, []), send(fld(this, f_imageUnifierProperties), jm_getColumns, []))),
            local(l_averageRatio, send(fld(this, f_imagesRatioUtil), jm_getAverage, [l_tempBufferedImageArray, l_totalImages])),
            local(l_averageRatioString, send(l_averageRatio, jm_toString, [])),
            if(cmp(gt, send(l_averageRatioString, jm_length, []), 4), [
                set(l_averageRatioString, send(l_averageRatioString, jm_substring, [0, 4]))], []),
            do(send(fld(this, f_avgRatioJTextField), jm_setText, [l_averageRatioString])),
            do(send(fld(this, f_fudgeItJButton), jm_setEnabled, [false])),
            if(not(send(fld(this, f_imagesRatioUtil), jm_isEqual, [l_tempBufferedImageArray, l_totalImages])), [
                if(fld(this, f_isImageFillIn), [
                    do(send(fld(this, f_fudgeItJButton), jm_setEnabled, [true]))], [])], []),
            do(send(this, jm_updateImage, [l_tempBufferedImageArray]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "updateImage", l_e]))])], none)]).

    
jmethod('JcImageUnifierJPanel', i, jm_updateImageWithFudgedImages, [],
    [nop,
        try([
            local(l_bufferedImageArray, send(send(this, jm_getImageProcessorInput, []), jm_getBufferedImageArray, [])),
            local(l_tempBufferedImageArray, newarr([alen(l_bufferedImageArray)], null)),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageArray)), [do(pre(l_index, i, 1))], [
                local(l_indexedImageIcon, send(send(fld(this, f_imageJList), jm_getModel, []), jm_getElementAt, [l_index])),
                local(l_bufferedImage, send(scall('JcImageUtil', jm_getInstance, []), jm_createBufferedImage, [idx(l_bufferedImageArray, send(l_indexedImageIcon, jm_getId, [])), send(send(fld(this, f_imageUnifierProperties), jm_getImageUnifierCell, []), jm_getWidth, []), send(send(fld(this, f_imageUnifierProperties), jm_getImageUnifierCell, []), jm_getHeight, []), false])),
                set(idx(l_tempBufferedImageArray, l_index), l_bufferedImage)]),
            local(l_totalImages, bin(i, mul, send(fld(this, f_imageUnifierProperties), jm_getRows, []), send(fld(this, f_imageUnifierProperties), jm_getColumns, []))),
            local(l_averageRatio, send(fld(this, f_imagesRatioUtil), jm_getAverage, [l_tempBufferedImageArray, l_totalImages])),
            local(l_fudgedBufferedImageArray, send(fld(this, f_imagesRatioUtil), jm_fudge, [l_tempBufferedImageArray, l_totalImages, l_averageRatio])),
            do(send(this, jm_updateImage, [l_fudgedBufferedImageArray]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "updateImageWithFudgedImages", l_e]))])], none)]).

    
jmethod('JcImageUnifierJPanel', i, jm_updateImage, [l_tempBufferedImageArray],
    [nop,
        set(fld(this, f_result), send(scall('JcImageUnifierUtil', jm_getInstance, []), jm_getImage, [l_tempBufferedImageArray, fld(this, f_imageUnifierProperties)])),
        local(l_image, new('JcImageIcon', [fld(this, f_result)])),
        local(l_label, new('JcJLabel', [l_image])),
        do(send(send(fld(this, f_jScrollPane2), jm_getViewport, []), jm_add, [l_label])),
        do(send(this, jm_updateUI, []))]).

    
jmethod('JcImageUnifierJPanel', i, jm_updateOnPropertiesChange, [],
    [nop,
        if(and(and(and(cmp(gt, send(send(fld(this, f_rowsJTextField), jm_getText, []), jm_length, []), 0), cmp(gt, send(send(fld(this, f_columnsJTextField), jm_getText, []), jm_length, []), 0)), cmp(gt, send(send(fld(this, f_cellWidthJTextField), jm_getText, []), jm_length, []), 0)), cmp(gt, send(send(fld(this, f_cellHeightJTextField), jm_getText, []), jm_length, []), 0)), [
            set(fld(this, f_imageUnifierProperties), new('JcImageUnifierProperties', [])),
            do(send(fld(this, f_imageUnifierProperties), jm_setRows, [send(fld(this, f_rowsJTextField), jm_getText, [])])),
            do(send(fld(this, f_imageUnifierProperties), jm_setColumns, [send(fld(this, f_columnsJTextField), jm_getText, [])])),
            local(l_imageUnifierCell, new('JcImageUnifierCell', [send(fld(this, f_cellWidthJTextField), jm_getText, []), send(fld(this, f_cellHeightJTextField), jm_getText, [])])),
            do(send(fld(this, f_imageUnifierProperties), jm_setImageUnifierCell, [l_imageUnifierCell])),
            local(l_cellRatio, bin(d, div, conv(d, send(l_imageUnifierCell, jm_getWidth, [])), send(l_imageUnifierCell, jm_getHeight, []))),
            local(l_cellRatioString, send(l_cellRatio, jm_toString, [])),
            if(cmp(gt, send(l_cellRatioString, jm_length, []), 4), [
                set(l_cellRatioString, send(l_cellRatioString, jm_substring, [0, 4]))], []),
            do(send(fld(this, f_cellRatioJTextField), jm_setText, [l_cellRatioString])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcImageUnifierJPanel', i, jm_initComponents, [],
    [nop,
        local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
        set(fld(this, f_jScrollPane1), new('JcJScrollPane', [])),
        set(fld(this, f_imageJList), new('JcJList', [])),
        set(fld(this, f_jScrollPane2), new('JcJScrollPane', [])),
        set(fld(this, f_jPanel1), new('JcJPanel', [])),
        set(fld(this, f_jButton1), new('JcJButton', [])),
        set(fld(this, f_upJButton), new('JcJButton', [])),
        set(fld(this, f_downJButton), new('JcJButton', [])),
        set(fld(this, f_fudgeItJButton), new('JcJButton', [])),
        set(fld(this, f_jLabel2), new('JcJLabel', [])),
        set(fld(this, f_columnsJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel1), new('JcJLabel', [])),
        set(fld(this, f_rowsJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel3), new('JcJLabel', [])),
        set(fld(this, f_cellWidthJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel4), new('JcJLabel', [])),
        set(fld(this, f_cellHeightJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel5), new('JcJLabel', [])),
        set(fld(this, f_cellRatioJTextField), new('JcJTextField', [])),
        set(fld(this, f_jLabel6), new('JcJLabel', [])),
        set(fld(this, f_avgRatioJTextField), new('JcJTextField', [])),
        set(fld(this, f_jButton2), new('JcJButton', [])),
        set(fld(this, f_jButtonOrder), new('JcJButton', [])),
        do(send(this, jm_setMinimumSize, [new('JcDimension', [500, 375])])),
        do(send(this, jm_setPreferredSize, [new('JcDimension', [0, 0])])),
        do(send(fld(this, f_imageJList), jm_setMinimumSize, [new('JcDimension', [50, 0])])),
        do(send(fld(this, f_jScrollPane1), jm_setViewportView, [fld(this, f_imageJList)])),
        do(send(fld(this, f_jButton1), jm_setText, ["Save"])),
        do(send(fld(this, f_jButton1), jm_addActionListener, [anon(1, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_1', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jButton1ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_upJButton), jm_setText, ["Up"])),
        do(send(fld(this, f_upJButton), jm_addActionListener, [anon(2, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_2', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_upJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_downJButton), jm_setText, ["Down"])),
        do(send(fld(this, f_downJButton), jm_addActionListener, [anon(3, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_3', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_downJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_fudgeItJButton), jm_setText, ["Fudge It!"])),
        do(send(fld(this, f_fudgeItJButton), jm_addActionListener, [anon(4, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_4', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_fudgeItJButtonActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel2), jm_setText, ["Columns:"])),
        do(send(fld(this, f_columnsJTextField), jm_setText, [fld(l_commonPhoneStrings, f_TWO)])),
        do(send(fld(this, f_columnsJTextField), jm_addActionListener, [anon(5, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_5', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_columnsJTextFieldActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_columnsJTextField), jm_addPropertyChangeListener, [anon(6, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_6', 'JcPropertyChangeListener', [], [m(jm_propertyChange, [l_evt], [nop,
                do(send(this, jm_columnsJTextFieldPropertyChange, [l_evt]))])], [])])),
        do(send(fld(this, f_columnsJTextField), jm_addKeyListener, [anon(7, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_7', 'JcKeyAdapter', [], [m(jm_keyPressed, [l_evt], [nop,
                do(send(this, jm_columnsJTextFieldKeyPressed, [l_evt]))]), m(jm_keyTyped, [l_evt], [nop,
                do(send(this, jm_columnsJTextFieldKeyTyped, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel1), jm_setText, ["Rows:"])),
        do(send(fld(this, f_rowsJTextField), jm_setText, [fld(l_commonPhoneStrings, f_TWO)])),
        do(send(fld(this, f_rowsJTextField), jm_addActionListener, [anon(8, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_8', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_rowsJTextFieldActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel3), jm_setText, ["Cell Width:"])),
        do(send(fld(this, f_cellWidthJTextField), jm_setText, ["200"])),
        do(send(fld(this, f_cellWidthJTextField), jm_addActionListener, [anon(9, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_9', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_cellWidthJTextFieldActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel4), jm_setText, ["Cell Height:"])),
        do(send(fld(this, f_cellHeightJTextField), jm_setText, ["150"])),
        do(send(fld(this, f_cellHeightJTextField), jm_addActionListener, [anon(10, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_10', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_cellHeightJTextFieldActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jLabel5), jm_setText, ["Cell Ratio:"])),
        do(send(fld(this, f_cellRatioJTextField), jm_setEditable, [false])),
        do(send(fld(this, f_jLabel6), jm_setText, ["Avg Image Ratio:"])),
        do(send(fld(this, f_avgRatioJTextField), jm_setEditable, [false])),
        do(send(fld(this, f_jButton2), jm_setText, [fld(fld(this, f_commonStrings), f_UPDATE)])),
        do(send(fld(this, f_jButton2), jm_addActionListener, [anon(11, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_11', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jButton2ActionPerformed, [l_evt]))])], [])])),
        do(send(fld(this, f_jButtonOrder), jm_setText, ["Order"])),
        do(send(fld(this, f_jButtonOrder), jm_addActionListener, [anon(12, 'JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_12', 'JcActionListener', [], [m(jm_actionPerformed, [l_evt], [nop,
                do(send(this, jm_jButtonOrderActionPerformed, [l_evt]))])], [])])),
        local(l_jPanel1Layout, new('JcGroupLayout', [fld(this, f_jPanel1)])),
        do(send(fld(this, f_jPanel1), jm_setLayout, [l_jPanel1Layout])),
        do(send(l_jPanel1Layout, jm_setHorizontalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addComponent, [fld(this, f_jButton1), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [send(send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_upJButton), sf('JcGroupLayout', 'PREFERRED_SIZE'), 71, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 10, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_downJButton), sf('JcGroupLayout', 'PREFERRED_SIZE'), 70, sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addComponent, [fld(this, f_fudgeItJButton), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel3)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 99, sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jLabel4)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), 96, sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addComponent, [fld(this, f_avgRatioJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jLabel6), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_cellRatioJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jLabel5), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_cellHeightJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_cellWidthJTextField), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jButton2), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), send(send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addComponent, [fld(this, f_jLabel1)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addComponent, [fld(this, f_rowsJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 103, sf('JcShort', 'MAX_VALUE')]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_columnsJTextField), sf('JcGroupLayout', 'DEFAULT_SIZE'), 102, sf('JcShort', 'MAX_VALUE')]), jm_addGap, [1, 1, 1])])])]), jm_addComponent, [fld(this, f_jButtonOrder), sf('JcGroupLayout', 'DEFAULT_SIZE'), 151, sf('JcShort', 'MAX_VALUE')])]), jm_addContainerGap, [])])])),
        do(send(l_jPanel1Layout, jm_setVerticalGroup, [send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(l_jPanel1Layout, jm_createSequentialGroup, []), jm_addContainerGap, []), jm_addComponent, [fld(this, f_jButton1)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_upJButton)]), jm_addComponent, [fld(this, f_downJButton)])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jButtonOrder)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_fudgeItJButton)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel2)]), jm_addComponent, [fld(this, f_columnsJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addGroup, [send(send(send(l_jPanel1Layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_BASELINE)]), jm_addComponent, [fld(this, f_jLabel1)]), jm_addComponent, [fld(this, f_rowsJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')])]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel3)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_cellWidthJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel4)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_cellHeightJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jButton2)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jLabel5)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_cellRatioJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addGap, [7, 7, 7]), jm_addComponent, [fld(this, f_jLabel6)]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_avgRatioJTextField), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addGap, [66, 66, 66])])])),
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [send(send(send(send(send(send(l_layout, jm_createSequentialGroup, []), jm_addComponent, [fld(this, f_jScrollPane1), sf('JcGroupLayout', 'PREFERRED_SIZE'), 84, sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jPanel1), sf('JcGroupLayout', 'PREFERRED_SIZE'), sf('JcGroupLayout', 'DEFAULT_SIZE'), sf('JcGroupLayout', 'PREFERRED_SIZE')]), jm_addPreferredGap, [fld(sf('JcLayoutStyle', 'ComponentPlacement'), f_RELATED)]), jm_addComponent, [fld(this, f_jScrollPane2), sf('JcGroupLayout', 'DEFAULT_SIZE'), 527, sf('JcShort', 'MAX_VALUE')])])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING), send(send(send(l_layout, jm_createSequentialGroup, []), jm_addGroup, [send(send(send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_TRAILING)]), jm_addComponent, [fld(this, f_jPanel1), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), 0, 445, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jScrollPane2), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 445, sf('JcShort', 'MAX_VALUE')]), jm_addComponent, [fld(this, f_jScrollPane1), fld(sf('JcGroupLayout', 'Alignment'), f_LEADING), sf('JcGroupLayout', 'DEFAULT_SIZE'), 445, sf('JcShort', 'MAX_VALUE')])]), jm_addContainerGap, [])])]))]).

    
jmethod('JcImageUnifierJPanel', i, jm_jButton2ActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateOnPropertiesChange, []))]).

    
jmethod('JcImageUnifierJPanel', i, jm_columnsJTextFieldKeyPressed, [l_evt],
    [nop]).

    
jmethod('JcImageUnifierJPanel', i, jm_columnsJTextFieldKeyTyped, [l_evt],
    [nop]).

    
jmethod('JcImageUnifierJPanel', i, jm_columnsJTextFieldPropertyChange, [l_evt],
    [nop]).

    
jmethod('JcImageUnifierJPanel', i, jm_fudgeItJButtonActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateImageWithFudgedImages, []))]).

    
jmethod('JcImageUnifierJPanel', i, jm_cellHeightJTextFieldActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateOnPropertiesChange, []))]).

    
jmethod('JcImageUnifierJPanel', i, jm_cellWidthJTextFieldActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateOnPropertiesChange, []))]).

    
jmethod('JcImageUnifierJPanel', i, jm_columnsJTextFieldActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateOnPropertiesChange, []))]).

    
jmethod('JcImageUnifierJPanel', i, jm_rowsJTextFieldActionPerformed, [l_evt],
    [nop,
        do(send(this, jm_updateOnPropertiesChange, []))]).

    
jmethod('JcImageUnifierJPanel', i, jm_jButton1ActionPerformed, [l_evt],
    [nop,
        try([
            local(l_fileArray, send(fld(this, f_imageProcessorInput), jm_getFiles, [])),
            local(l_file, idx(l_fileArray, 0)),
            local(l_filePath, send(l_file, jm_getAbsolutePath, [])),
            local(l_extensionIndex, send(l_filePath, jm_indexOf, [fld(fld(this, f_imageStrings), f_PNG_EXTENSION)])),
            set(l_filePath, send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(l_filePath, jm_substring, [0, l_extensionIndex])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_UNDERSCORE)]), jm_appendint, [conv(i, send(fld(this, f_imageUnifierProperties), jm_getColumns, []))]), jm_append, ["_By_"]), jm_appendint, [conv(i, send(fld(this, f_imageUnifierProperties), jm_getRows, []))]), jm_append, ["_Unified"]), jm_append, [fld(fld(this, f_imageStrings), f_PNG_EXTENSION)]), jm_toString, [])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("New File Path: "), str(l_filePath)), this, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_outputFile, new('JcFile', [l_filePath])),
            do(send(scall('JcImagePersistanceUtil', jm_getInstance, []), jm_saveWithBatik, [scall('JcFileWrapperUtil', jm_wrapFile, [l_outputFile]), fld(this, f_result)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "jButton1ActionPerformed", l_e]))])], none)]).

    
jmethod('JcImageUnifierJPanel', i, jm_downJButtonActionPerformed, [l_evt],
    [nop,
        local(l_index, send(fld(this, f_imageJList), jm_getSelectedIndex, [])),
        local(l_defaultListModel, send(fld(this, f_imageJList), jm_getModel, [])),
        if(and(cmp(ge, l_index, 0), cmp(lt, bin(i, add, l_index, 1), send(l_defaultListModel, jm_size, []))), [
            local(l_indexedImageIcon, send(l_defaultListModel, jm_remove, [l_index])),
            do(send(l_defaultListModel, jm_insertElementAt, [l_indexedImageIcon, bin(i, add, l_index, 1)])),
            do(send(fld(this, f_imageJList), jm_setSelectedIndex, [bin(i, add, l_index, 1)])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcImageUnifierJPanel', i, jm_upJButtonActionPerformed, [l_evt],
    [nop,
        local(l_index, send(fld(this, f_imageJList), jm_getSelectedIndex, [])),
        if(cmp(gt, l_index, 0), [
            local(l_defaultListModel, send(fld(this, f_imageJList), jm_getModel, [])),
            local(l_indexedImageIcon, send(l_defaultListModel, jm_remove, [l_index])),
            do(send(l_defaultListModel, jm_insertElementAt, [l_indexedImageIcon, bin(i, sub, l_index, 1)])),
            do(send(fld(this, f_imageJList), jm_setSelectedIndex, [bin(i, sub, l_index, 1)])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcImageUnifierJPanel', i, jm_jButtonOrderActionPerformed, [l_evt],
    [nop,
        local(l_defaultListModel, send(fld(this, f_imageJList), jm_getModel, [])),
        local(l_size, send(l_defaultListModel, jm_size, [])),
        local(l_last, bin(i, sub, l_size, 1)),
        for([local(l_index, l_last)], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_indexedImageIcon, send(l_defaultListModel, jm_remove, [l_last])),
            do(send(l_defaultListModel, jm_insertElementAt, [l_indexedImageIcon, bin(i, sub, l_last, l_index)]))]),
        if(cmp(gt, l_size, 0), [
            do(send(fld(this, f_imageJList), jm_setSelectedIndex, [0])),
            do(send(this, jm_updateImage, []))], [])]).

    
jmethod('JcImageUnifierJPanel', i, jm_getImageProcessorInput, [],
    [nop,
        ret(fld(this, f_imageProcessorInput))]).

    
jmethod('JcImageUnifierJPanel', i, jm_setImageProcessorInput, [l_imageProcessorInput],
    [nop,
        set(fld(this, f_imageProcessorInput), l_imageProcessorInput),
        do(send(this, jm_init, []))]).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_1', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_2', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_3', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_4', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_5', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_6', 'JcPropertyChangeListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_7', 'JcKeyAdapter', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_8', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_9', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_10', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_11', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

jclass('JcAnon_org_allbinary_image_gui_ImageUnifierJPanel_12', 'JcActionListener', [], [jcap = []], [], 'org.allbinary.image.gui', anonymous).

