% Generated Code Do Not Modify

jclass('JcPlayerGameInputGameLayer', 'JcAllBinaryGameLayer', ['JcPlayerGameInputCompositeInterface'], [f_playerGameInput = null], [], 'org.allbinary.game.layer', class).

jmethod('JcPlayerGameInputGameLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryGameLayer', jclinit, []))]).

    
jmethod('JcPlayerGameInputGameLayer', s, jnew, [l_playerInputId],
    [ret(alloc('JcPlayerGameInputGameLayer', jinit_JcPlayerGameInputGameLayer, [l_playerInputId], false))]).

jmethod('JcPlayerGameInputGameLayer', i, jinit_JcPlayerGameInputGameLayer, [l_playerInputId],
    [nop,
        do(nv(this, 'JcAllBinaryGameLayer', jinit_JcAllBinaryGameLayer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 0, 0]), new('JcStaticViewPosition', [0, 0, 0])])),
        set(fld(this, f_playerGameInput), new('JcPlayerGameInput', [send(this, jm_getGameKeyEventList, []), new('JcBasicArrayListD', []), l_playerInputId])),
        local(l_canvasStrings, scall('JcCanvasStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, ["Danger Danger Danger: Should Not Be Called Except For Testing Input", this, fld(l_canvasStrings, f_PAINT)]))]).

    
jmethod('JcPlayerGameInputGameLayer', i, jm_getPlayerGameInput, [],
    [nop,
        ret(fld(this, f_playerGameInput))]).

    
jmethod('JcPlayerGameInputGameLayer', i, jm_initInputProcessors, [],
    [nop]).

    
jmethod('JcPlayerGameInputGameLayer', i, jm_processInput, [l_myManager],
    [nop,
        if(any([and(ne(l_myManager, null), not(inst(l_myManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcAllBinaryGameLayer', jm_processInput, [l_myManager]))], [])]).

    
jmethod('JcPlayerGameInputGameLayer', i, jm_paint, [l_graphics],
    [nop]).

