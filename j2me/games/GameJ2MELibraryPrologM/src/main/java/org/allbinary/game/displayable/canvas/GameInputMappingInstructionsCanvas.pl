% Generated Code Do Not Modify

jclass('JcGameInputMappingInstructionsCanvas', 'JcGameCommandCanvas', [], [f_drawStringUtil = null, f_TITLE = null, f_instructions = null, f_colorFillPaintable = null, f_anchor = 0], ['DISPLAY' = null, 'CLOSE' = null, 'NAME' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameInputMappingInstructionsCanvas', s, jclinit, [],
    [nop,
        do(scall('JcGameCommandCanvas', jclinit, [])),
        set(sf('JcGameInputMappingInstructionsCanvas', 'DISPLAY'), new('JcCommand', ["Help", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(sf('JcGameInputMappingInstructionsCanvas', 'CLOSE'), new('JcCommand', ["Close", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 1])),
        set(sf('JcGameInputMappingInstructionsCanvas', 'NAME'), "GameInputMappingInstructionsCanvas")]).

    
jmethod('JcGameInputMappingInstructionsCanvas', s, jnew, [l_commandListener, l_allBinaryGameLayerManager],
    [ret(alloc('JcGameInputMappingInstructionsCanvas', jinit_JcGameInputMappingInstructionsCanvas, [l_commandListener, l_allBinaryGameLayerManager], false))]).

jmethod('JcGameInputMappingInstructionsCanvas', i, jinit_JcGameInputMappingInstructionsCanvas, [l_commandListener, l_allBinaryGameLayerManager],
    [nop,
        do(nv(this, 'JcGameCommandCanvas', jinit_JcGameCommandCanvas, [l_commandListener, sf('JcGameInputMappingInstructionsCanvas', 'NAME'), send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), send(l_allBinaryGameLayerManager, jm_getForegroundBasicColor, [])])),
        set(fld(this, f_drawStringUtil), scall('JcDrawStringUtil', jm_getInstance, [])),
        set(fld(this, f_TITLE), "Input Instructions"),
        set(fld(this, f_instructions), arr(["Add Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the '1' key to select the Fire action)", "2. Make the newly desired input for the selected action.", "(Example: Press 'f' to add it to the selected action)", "Note: If the input is already mapped to another action then it will not be added. You", "will need to deleted from the other action before adding it to another.", "Warning: Not all keys map for a given platform and show as Unknown.", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), "Remove Input Mapping:", "1. Select the desired action by generating a currently defined input for a given action.", "(Example: Press the key '1' to select the Fire action)", "2. Select a mapped input for the selected action.", "(Example: Press the key '1' to select the '1' key input for the selected Fire action)", "3. Press the Delete Key."])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_colorFillPaintable), send(scall('JcColorFillPaintableFactory', jm_getInstance, []), jm_getInstance, [send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), false]))]).

    
jmethod('JcGameInputMappingInstructionsCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [sf('JcGameInputMappingInstructionsCanvas', 'CLOSE')])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcGameInputMappingInstructionsCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_colorFillPaintable), jm_paint, [l_graphics])),
        local(l_halfWidth, send(fld(this, f_displayInfo), jm_getLastHalfWidth, [])),
        local(l_beginWidth, bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [fld(this, f_TITLE)]), 1)),
        do(send(l_graphics, jm_setColor, [fld(this, f_foregroundColor)])),
        do(send(l_graphics, jm_drawString, [fld(this, f_TITLE), bin(i, sub, l_halfWidth, l_beginWidth), fld(this, f_fontHeight), fld(this, f_anchor)])),
        do(send(fld(this, f_drawStringUtil), jm_drawCenterStrings, [l_graphics, fld(this, f_instructions), send(fld(this, f_displayInfo), jm_getLastWidth, []), fld(this, f_fontHeight), l_halfWidth, bin(i, mul, 3, fld(this, f_fontHeight))])),
        do(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))]).

