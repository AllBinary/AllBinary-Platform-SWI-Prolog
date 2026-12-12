% Generated Code Do Not Modify

jclass('JcPreGameSelectorPaintable', 'JcInitUpdatePaintable', [], [f_title = null, f_canvasDrawLineString = null, f_preGameScrollSelectionForm = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcPreGameSelectorPaintable', s, jclinit, [],
    [nop,
        do(scall('JcInitUpdatePaintable', jclinit, []))]).

    
jmethod('JcPreGameSelectorPaintable', s, jnew, [l_title, l_preGameScrollSelectionForm],
    [ret(alloc('JcPreGameSelectorPaintable', jinit_JcPreGameSelectorPaintable, [l_title, l_preGameScrollSelectionForm], false))]).

jmethod('JcPreGameSelectorPaintable', i, jinit_JcPreGameSelectorPaintable, [l_title, l_preGameScrollSelectionForm],
    [nop,
        do(nv(this, 'JcInitUpdatePaintable', jinit_JcInitUpdatePaintable, [])),
        set(fld(this, f_title), l_title),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_canvasDrawLineString), new('JcCanvasDrawLineString', [send(l_displayInfo, jm_getLastHalfWidth, []), 0])),
        set(fld(this, f_preGameScrollSelectionForm), l_preGameScrollSelectionForm)]).

    
jmethod('JcPreGameSelectorPaintable', i, jm_update, [],
    [nop,
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_canvasDrawLineString), new('JcCanvasDrawLineString', [send(l_displayInfo, jm_getLastHalfWidth, []), 0]))]).

    
jmethod('JcPreGameSelectorPaintable', i, jm_paint, [l_graphics],
    [nop,
        do(send(l_graphics, jm_setColor, [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), jm_intValue, [])])),
        do(send(fld(this, f_canvasDrawLineString), jm_paint, [l_graphics, fld(this, f_title), 0])),
        do(send(send(this, jm_getPreGameSelectionForm, []), jm_paint, [l_graphics]))]).

    
jmethod('JcPreGameSelectorPaintable', i, jm_getPreGameSelectionForm, [],
    [nop,
        ret(fld(this, f_preGameScrollSelectionForm))]).

