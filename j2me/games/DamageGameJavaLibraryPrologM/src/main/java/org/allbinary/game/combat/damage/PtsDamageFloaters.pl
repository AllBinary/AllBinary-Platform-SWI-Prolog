% Generated Code Do Not Modify

jclass('JcPtsDamageFloaters', 'JcDamageFloaters', [], [f_basicSetColorUtil = null, f_layerInterface = null, f_lastDamage = null, f_lastDamageString = null, f_lastDamageStringSizeArray = null, f_circularIndexUtil = null, f_primitiveLongUtil = null, f_myRandomFactory = null], ['basicColorArrayIndexer' = null], 'org.allbinary.game.combat.damage', class).

jmethod('JcPtsDamageFloaters', s, jclinit, [],
    [nop,
        do(scall('JcDamageFloaters', jclinit, [])),
        set(sf('JcPtsDamageFloaters', 'basicColorArrayIndexer'), new('JcBasicColorArrayIndexer', [arr([fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_YELLOW), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLUE)])]))]).

    
jmethod('JcPtsDamageFloaters', s, jnew, [l_layerInterface],
    [ret(alloc('JcPtsDamageFloaters', jinit_JcPtsDamageFloaters, [l_layerInterface], false))]).

jmethod('JcPtsDamageFloaters', i, jinit_JcPtsDamageFloaters, [l_layerInterface],
    [nop,
        do(nv(this, 'JcDamageFloaters', jinit_JcDamageFloaters, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_lastDamage), newarr([5], 0)),
        set(fld(this, f_lastDamageString), newarr([5, 0], 0)),
        set(fld(this, f_lastDamageStringSizeArray), newarr([5], 0)),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [5])),
        set(fld(this, f_myRandomFactory), scall('JcMyRandomFactory', jm_getInstance, [])),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [100000])),
        set(fld(this, f_layerInterface), l_layerInterface),
        local(l_CHAR_ARRAY, send(scall('JcCharArrayFactory', jm_getInstance, []), jm_getZeroCharArray, [])),
        for([local(l_index, bin(i, sub, alen(fld(this, f_lastDamageString)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_lastDamageString), l_index), l_CHAR_ARRAY)])]).

    
jmethod('JcPtsDamageFloaters', i, jm_add, [l_damage],
    [nop,
        local(l_index, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        set(idx(fld(this, f_lastDamage), l_index), l_damage),
        set(idx(fld(this, f_lastDamageString), l_index), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [idx(fld(this, f_lastDamage), l_index)])),
        set(idx(fld(this, f_lastDamageStringSizeArray), l_index), send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, [])),
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcPtsDamageFloaters', i, jm_paint, [l_graphics],
    [nop,
        local(l_viewPosition, send(fld(this, f_layerInterface), jm_getViewPosition, [])),
        local(l_x, send(l_viewPosition, jm_getX, [])),
        local(l_y, send(l_viewPosition, jm_getY, [])),
        for([local(l_index, bin(i, sub, alen(fld(this, f_lastDamage)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(ne(idx(fld(this, f_lastDamage), l_index), 0), [
                local(l_delta, bin(i, mul, 10, bin(i, add, l_index, 2))),
                do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(sf('JcPtsDamageFloaters', 'basicColorArrayIndexer'), jm_get, [])])),
                do(send(l_graphics, jm_drawChars, [idx(fld(this, f_lastDamageString), l_index), 0, idx(fld(this, f_lastDamageStringSizeArray), l_index), bin(i, sub, l_x, send(fld(this, f_myRandomFactory), jm_getNextInt, [l_delta])), bin(i, sub, l_y, l_delta), 0])),
                do(send(sf('JcPtsDamageFloaters', 'basicColorArrayIndexer'), jm_next, []))], []),
            set(idx(fld(this, f_lastDamage), l_index), 0)])]).

