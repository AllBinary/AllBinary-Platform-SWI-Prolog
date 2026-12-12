% Generated Code Do Not Modify

jclass('JcHighScoresCanvasLevelChangeInputProcessor', 'JcHighScoresCanvasInputProcessor', ['JcUpdateMyFontInterface'], [f_displayInfoSingleton = null, f_INSTRUCTIONS = null, f_myFontProcessor = null, f_anchor = 0, f_fontHeight = 0], [], 'org.allbinary.game.score', class).

jmethod('JcHighScoresCanvasLevelChangeInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcHighScoresCanvasInputProcessor', jclinit, []))]).

    
jmethod('JcHighScoresCanvasLevelChangeInputProcessor', s, jnew, [l_highScoresCanvas],
    [ret(alloc('JcHighScoresCanvasLevelChangeInputProcessor', jinit_JcHighScoresCanvasLevelChangeInputProcessor, [l_highScoresCanvas], false))]).

jmethod('JcHighScoresCanvasLevelChangeInputProcessor', i, jinit_JcHighScoresCanvasLevelChangeInputProcessor, [l_highScoresCanvas],
    [nop,
        do(nv(this, 'JcHighScoresCanvasInputProcessor', jinit_JcHighScoresCanvasInputProcessor, [l_highScoresCanvas])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_INSTRUCTIONS), "(Right = Next Track, Left = Previous Track)"),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_fontHeight), 0)]).

    
jmethod('JcHighScoresCanvasLevelChangeInputProcessor', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcHighScoresCanvasLevelChangeInputProcessor', i, jm_open, [],
    [nop,
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_addListener, [this]))]).

    
jmethod('JcHighScoresCanvasLevelChangeInputProcessor', i, jm_close, [],
    [nop,
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_removeListener, [this]))]).

    
jmethod('JcHighScoresCanvasLevelChangeInputProcessor', i, jm_update, [],
    [nop,
        local(l_list, send(this, jm_getGameKeyEventList, [])),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, idx(fld(l_list, f_objectArray), l_index)),
            local(l_key, scall('JcGameKeyEventUtil', jm_getKey, [l_anyType])),
            if(eq(l_key, sf('JcCanvas', 'RIGHT')), [
                do(send(send(send(this, jm_getHighScoresCanvas, []), jm_getGameInfo, []), jm_nextGameLevel, []))], [
                if(eq(l_key, sf('JcCanvas', 'LEFT')), [
                do(send(send(send(this, jm_getHighScoresCanvas, []), jm_getGameInfo, []), jm_previousGameLevel, []))], [])]),
            do(send(send(this, jm_getHighScoresCanvas, []), jm_executeUpdate, []))]),
        do(send(l_list, jm_clear, []))]).

    
jmethod('JcHighScoresCanvasLevelChangeInputProcessor', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcHighScoresCanvasInputProcessor', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        local(l_width, send(fld(this, f_displayInfoSingleton), jm_getLastWidth, [])),
        local(l_topScoresWidth, bin(i, shr, send(send(l_graphics, jm_getFont, []), jm_stringWidth, [fld(this, f_INSTRUCTIONS)]), 1)),
        do(send(l_graphics, jm_drawString, [fld(this, f_INSTRUCTIONS), bin(i, sub, bin(i, shr, l_width, 1), l_topScoresWidth), bin(i, mul, fld(this, f_fontHeight), 2), fld(this, f_anchor)]))]).

