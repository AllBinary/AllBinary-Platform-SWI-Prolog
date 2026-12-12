% Generated Code Do Not Modify

jclass('JcJ2MEKeyFactory', 'JObject', [], [f_gameKeyFactory = null], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcJ2MEKeyFactory', s, jclinit, [],
    [nop,
        set(sf('JcJ2MEKeyFactory', 'instance'), new('JcJ2MEKeyFactory', []))]).

    
jmethod('JcJ2MEKeyFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcJ2MEKeyFactory', 'instance'))]).

    
jmethod('JcJ2MEKeyFactory', s, jnew, [],
    [ret(alloc('JcJ2MEKeyFactory', jinit_JcJ2MEKeyFactory, [], false))]).

jmethod('JcJ2MEKeyFactory', i, jinit_JcJ2MEKeyFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_gameKeyFactory), scall('JcGameKeyFactory', jm_getInstance, []))]).

    
jmethod('JcJ2MEKeyFactory', i, jm_init, [],
    [nop,
        local(l_gameKeyArray, arr([fld(fld(this, f_gameKeyFactory), f_DOWN), fld(fld(this, f_gameKeyFactory), f_FIRE), fld(fld(this, f_gameKeyFactory), f_GAME_A), fld(fld(this, f_gameKeyFactory), f_GAME_B), fld(fld(this, f_gameKeyFactory), f_GAME_C), fld(fld(this, f_gameKeyFactory), f_GAME_D), fld(fld(this, f_gameKeyFactory), f_KEY_NUM0), fld(fld(this, f_gameKeyFactory), f_KEY_NUM1), fld(fld(this, f_gameKeyFactory), f_KEY_NUM2), fld(fld(this, f_gameKeyFactory), f_KEY_NUM3), fld(fld(this, f_gameKeyFactory), f_KEY_NUM4), fld(fld(this, f_gameKeyFactory), f_KEY_NUM5), fld(fld(this, f_gameKeyFactory), f_KEY_NUM6), fld(fld(this, f_gameKeyFactory), f_KEY_NUM7), fld(fld(this, f_gameKeyFactory), f_KEY_NUM8), fld(fld(this, f_gameKeyFactory), f_KEY_NUM9), fld(fld(this, f_gameKeyFactory), f_KEY_POUND), fld(fld(this, f_gameKeyFactory), f_KEY_STAR), fld(fld(this, f_gameKeyFactory), f_LEFT), fld(fld(this, f_gameKeyFactory), f_LEVEL_DOWN), fld(fld(this, f_gameKeyFactory), f_LEVEL_UP), fld(fld(this, f_gameKeyFactory), f_NONE), fld(fld(this, f_gameKeyFactory), f_RIGHT), fld(fld(this, f_gameKeyFactory), f_UP)])),
        local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
        for([local(l_index, alen(l_gameKeyArray))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(l_inputFactory, jm_add, [send(idx(l_gameKeyArray, l_index), jm_getId, []), idx(l_gameKeyArray, l_index)]))])]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isSubmission, [l_input],
    [nop,
        if(eq(l_input, fld(fld(this, f_gameKeyFactory), f_FIRE)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isDelete, [l_input],
    [nop,
        if(eq(l_input, fld(fld(this, f_gameKeyFactory), f_GAME_D)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isBackSpace, [l_input],
    [nop,
        ret(false)]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isUp, [l_input],
    [nop,
        if(eq(l_input, fld(fld(this, f_gameKeyFactory), f_UP)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isDown, [l_input],
    [nop,
        if(eq(l_input, fld(fld(this, f_gameKeyFactory), f_DOWN)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isLeft, [l_input],
    [nop,
        if(eq(l_input, fld(fld(this, f_gameKeyFactory), f_LEFT)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isRight, [l_input],
    [nop,
        if(eq(l_input, fld(fld(this, f_gameKeyFactory), f_RIGHT)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcJ2MEKeyFactory', i, jm_isEnter, [l_input],
    [nop,
        if(eq(l_input, fld(fld(this, f_gameKeyFactory), f_FIRE)), [
            ret(true)], []),
        ret(false)]).

