% Generated Code Do Not Modify

jclass('JcCommonButtons', 'JObject', [], [f_STANDARD_BUTTON_SIZE = 0, f_NORMAL_BUTTON = null, f_LARGE_BUTTON = null], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcCommonButtons', s, jclinit, [],
    [nop,
        set(sf('JcCommonButtons', 'instance'), new('JcCommonButtons', []))]).

    
jmethod('JcCommonButtons', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCommonButtons', 'instance'))]).

    
jmethod('JcCommonButtons', s, jnew, [],
    [ret(alloc('JcCommonButtons', jinit_JcCommonButtons, [], false))]).

jmethod('JcCommonButtons', i, jinit_JcCommonButtons, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_commonButtonSize, 128),
        while(cmp(gt, l_commonButtonSize, 64), [
            local(l_totalColumns, bin(i, div, send(l_displayInfo, jm_getLastWidth, []), l_commonButtonSize)),
            local(l_totalRows, bin(i, div, send(l_displayInfo, jm_getLastHeight, []), l_commonButtonSize)),
            local(l_max, l_totalColumns),
            if(cmp(gt, l_totalRows, l_max), [
                set(l_max, l_totalRows)], []),
            if(cmp(gt, l_max, 9), [
                break], []),
            set(l_commonButtonSize, bin(i, shr, l_commonButtonSize, 1))]),
        set(fld(this, f_STANDARD_BUTTON_SIZE), l_commonButtonSize),
        set(fld(this, f_NORMAL_BUTTON), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), fld(this, f_STANDARD_BUTTON_SIZE), fld(this, f_STANDARD_BUTTON_SIZE)])),
        set(fld(this, f_LARGE_BUTTON), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), bin(i, shl, fld(this, f_STANDARD_BUTTON_SIZE), 1), bin(i, shl, fld(this, f_STANDARD_BUTTON_SIZE), 1)]))]).

