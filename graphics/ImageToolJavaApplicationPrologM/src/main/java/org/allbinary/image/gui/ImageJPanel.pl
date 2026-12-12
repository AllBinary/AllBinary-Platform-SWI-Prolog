% Generated Code Do Not Modify

jclass('JcImageJPanel', 'JcJPanel', [], [f_logUtil = null, f_commonStrings = null, f_canvasStrings = null, f_isDrawn = false, f_bufferedImage = null], [], 'org.allbinary.image.gui', class).

jmethod('JcImageJPanel', s, jclinit, [],
    [nop,
        do(scall('JcJPanel', jclinit, []))]).

    
jmethod('JcImageJPanel', s, jnew, [l_bufferedImage],
    [ret(alloc('JcImageJPanel', jinit_JcImageJPanel, [l_bufferedImage], false))]).

jmethod('JcImageJPanel', i, jinit_JcImageJPanel, [l_bufferedImage],
    [nop,
        do(nv(this, 'JcJPanel', jinit_JcJPanel, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_canvasStrings), scall('JcCanvasStrings', jm_getInstance, [])),
        set(fld(this, f_isDrawn), false),
        do(send(this, jm_initComponents, [])),
        set(fld(this, f_bufferedImage), l_bufferedImage),
        do(send(this, jm_setSize, [send(fld(this, f_bufferedImage), jm_getWidth, [null]), send(fld(this, f_bufferedImage), jm_getHeight, [null])]))]).

    
jmethod('JcImageJPanel', i, jm_paint, [l_graphics],
    [nop,
        if(not(fld(this, f_isDrawn)), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_canvasStrings), f_PAINT)])),
            do(send(l_graphics, jm_drawImage, [fld(this, f_bufferedImage), 0, 0, send(fld(this, f_bufferedImage), jm_getWidth, [null]), send(fld(this, f_bufferedImage), jm_getHeight, [null]), null])),
            set(fld(this, f_isDrawn), true)], [])]).

    
jmethod('JcImageJPanel', i, jm_initComponents, [],
    [nop,
        local(l_layout, new('JcGroupLayout', [this])),
        do(send(this, jm_setLayout, [l_layout])),
        do(send(l_layout, jm_setHorizontalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 400, sf('JcShort', 'MAX_VALUE')])])),
        do(send(l_layout, jm_setVerticalGroup, [send(send(l_layout, jm_createParallelGroup, [fld(sf('JcGroupLayout', 'Alignment'), f_LEADING)]), jm_addGap, [0, 300, sf('JcShort', 'MAX_VALUE')])]))]).

