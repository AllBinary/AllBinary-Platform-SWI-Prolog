% Generated Code Do Not Modify

jclass('JcCheatGameInputProcessor', 'JcPlayerGameInput', [], [f_PROCESS_GAME = null, f_gameCanvas = null, f_gameKeyFactory = null], ['inputProcessor' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcCheatGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, [])),
        set(sf('JcCheatGameInputProcessor', 'inputProcessor'), sf('JcSpecialGameInputFactory', 'NO_SPECIAL_GAME_INPUT'))]).

    
jmethod('JcCheatGameInputProcessor', s, jnew, [l_gameCanvas],
    [ret(alloc('JcCheatGameInputProcessor', jinit_JcCheatGameInputProcessor, [l_gameCanvas], false))]).

jmethod('JcCheatGameInputProcessor', i, jinit_JcCheatGameInputProcessor, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [new('JcBasicArrayListD', []), new('JcBasicArrayListD', []), neg(i, 1)])),
        set(fld(this, f_PROCESS_GAME), "processGame"),
        set(fld(this, f_gameKeyFactory), scall('JcGameKeyFactory', jm_getInstance, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcCheatGameInputProcessor', i, jm_update, [],
    [nop,
        try([
            local(l_gameLayerManager, send(fld(this, f_gameCanvas), jm_getLayerManager, [])),
            local(l_list, send(this, jm_getGameKeyEventList, [])),
            local(l_size, send(l_list, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_anyType, idx(fld(l_list, f_objectArray), l_index)),
                local(l_key, scall('JcGameKeyEventUtil', jm_getKey, [l_anyType])),
                if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_LEVEL_DOWN), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_strafeLeft, [])),
                    break], [
                    if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_LEVEL_UP), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_strafeRight, [])),
                    break], [])]),
                if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_LEFT), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_left, [])),
                    break], [
                    if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_RIGHT), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_right, [])),
                    break], [
                    if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_UP), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_up, [])),
                    break], [
                    if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_DOWN), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_down, [])),
                    break], [
                    if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_KEY_NUM1), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_special1, [l_gameLayerManager, sf('JcGameKeyEvent', 'NONE')])),
                    break], [
                    if(eq(l_key, send(fld(fld(this, f_gameKeyFactory), f_KEY_NUM3), jm_getId, [])), [
                    do(send(sf('JcCheatGameInputProcessor', 'inputProcessor'), jm_special2, [l_gameLayerManager, sf('JcGameKeyEvent', 'NONE')])),
                    break], [])])])])])])]),
            do(send(l_list, jm_clear, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_UPDATE), l_e]))])], none)]).

