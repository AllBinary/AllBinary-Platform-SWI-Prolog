% Generated Code Do Not Modify

jclass('JcDemoCanvasBasicStartInputProcessor', 'JcBasicMenuInputProcessor', [], [], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcDemoCanvasBasicStartInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcBasicMenuInputProcessor', jclinit, []))]).

    
jmethod('JcDemoCanvasBasicStartInputProcessor', s, jnew, [l_gameKeyEventList, l_gameCanvas],
    [ret(alloc('JcDemoCanvasBasicStartInputProcessor', jinit_JcDemoCanvasBasicStartInputProcessor, [l_gameKeyEventList, l_gameCanvas], false))]).

jmethod('JcDemoCanvasBasicStartInputProcessor', i, jinit_JcDemoCanvasBasicStartInputProcessor, [l_gameKeyEventList, l_gameCanvas],
    [nop,
        do(nv(this, 'JcBasicMenuInputProcessor', jinit_JcBasicMenuInputProcessor, [l_gameKeyEventList, neg(i, 1), l_gameCanvas]))]).

    
jmethod('JcDemoCanvasBasicStartInputProcessor', i, jm_processInputList, [],
    [nop,
        local(l_list, send(this, jm_getGameKeyEventList, [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_gameKeyEvent, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_gameKeyEvent, idx(fld(l_list, f_objectArray), l_index)),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Start GameKey: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_gameKeyEvent])]), jm_toString, []), this, fld(scall('JcGameInputStrings', jm_getInstance, []), f_PROCESS_INPUT)]))]),
        do(send(send(send(this, jm_getCanvas, []), jm_getCustomCommandListener, []), jm_commandAction, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_START_COMMAND), sf('JcNullCanvas', 'NULL_CANVAS')])),
        ret(l_size)]).

