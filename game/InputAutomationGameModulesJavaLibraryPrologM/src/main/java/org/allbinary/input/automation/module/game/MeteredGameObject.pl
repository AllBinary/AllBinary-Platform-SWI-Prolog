% Generated Code Do Not Modify

jclass('JcMeteredGameObject', 'JObject', ['JcMeteredGameObjectInterface'], [f_ratios = null, f_good = false, f_dropping = false, f_minX = null, f_maxX = null, f_y = null, f_size = null, f_RATIOS_LABEL = null, f_IS_GOOD_LABEL = null, f_IS_DROPPPING_LABEL = null], [], 'org.allbinary.input.automation.module.game', class).

jmethod('JcMeteredGameObject', s, jclinit, [],
    [nop]).

    
jmethod('JcMeteredGameObject', s, jnew, [l_bufferedImage, l_minX, l_maxX, l_y],
    [ret(alloc('JcMeteredGameObject', jinit_JcMeteredGameObject, [l_bufferedImage, l_minX, l_maxX, l_y], false))]).

jmethod('JcMeteredGameObject', i, jinit_JcMeteredGameObject, [l_bufferedImage, l_minX, l_maxX, l_y],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_good), false),
        set(fld(this, f_dropping), false),
        set(fld(this, f_RATIOS_LABEL), "Ratios: "),
        set(fld(this, f_IS_GOOD_LABEL), "isGood: "),
        set(fld(this, f_IS_DROPPPING_LABEL), "isDropping: "),
        do(send(this, jm_setRatios, [newarr([alen(l_bufferedImage)], null)])),
        do(send(this, jm_setMinX, [l_minX])),
        do(send(this, jm_setMaxX, [l_maxX])),
        do(send(this, jm_setY, [l_y])),
        do(send(this, jm_setSize, [bin(i, sub, l_maxX, l_minX)])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImage)), [do(pre(l_index, i, 1))], [
            local(l_nominator, scall('JcGraphicsAnalysisUtil', jm_getNominator, [idx(l_bufferedImage, l_index), send(this, jm_getMinX, []), send(this, jm_getMaxX, []), send(this, jm_getY, [])])),
            set(idx(send(this, jm_getRatios, []), l_index), bin(d, div, l_nominator, send(this, jm_getSize, [])))]),
        if(cmp(gt, send(idx(send(this, jm_getRatios, []), bin(i, sub, alen(l_bufferedImage), 1)), jm_doubleValue, []), conv(d, 0.93)), [
            do(send(this, jm_setGood, [true]))], [
            do(send(this, jm_setGood, [false]))]),
        if(cmp(lt, send(idx(send(this, jm_getRatios, []), bin(i, sub, alen(l_bufferedImage), 1)), jm_doubleValue, []), send(idx(send(this, jm_getRatios, []), 0), jm_doubleValue, [])), [
            do(send(this, jm_setDropping, [true]))], [
            do(send(this, jm_setDropping, [false]))])]).

    
jmethod('JcMeteredGameObject', i, jm_isGood, [],
    [nop,
        ret(fld(this, f_good))]).

    
jmethod('JcMeteredGameObject', i, jm_setGood, [l_good],
    [nop,
        set(fld(this, f_good), l_good)]).

    
jmethod('JcMeteredGameObject', i, jm_isDropping, [],
    [nop,
        ret(fld(this, f_dropping))]).

    
jmethod('JcMeteredGameObject', i, jm_setDropping, [l_dropping],
    [nop,
        set(fld(this, f_dropping), l_dropping)]).

    
jmethod('JcMeteredGameObject', i, jm_getRatios, [],
    [nop,
        ret(fld(this, f_ratios))]).

    
jmethod('JcMeteredGameObject', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_RATIOS_LABEL)])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(send(this, jm_getRatios, []))), [do(pre(l_index, i, 1))], [
            do(send(l_stringBuffer, jm_append, [send(idx(send(this, jm_getRatios, []), l_index), jm_toString, [])])),
            if(cmp(lt, l_index, bin(i, sub, alen(send(this, jm_getRatios, [])), 1)), [
                do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_COMMA_SEP)]))], [])]),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IS_GOOD_LABEL)])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isGood, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IS_DROPPPING_LABEL)])),
        do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isDropping, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcMeteredGameObject', i, jm_setRatios, [l_ratios],
    [nop,
        set(fld(this, f_ratios), l_ratios)]).

    
jmethod('JcMeteredGameObject', i, jm_getMinX, [],
    [nop,
        ret(fld(this, f_minX))]).

    
jmethod('JcMeteredGameObject', i, jm_setMinX, [l_minX],
    [nop,
        set(fld(this, f_minX), l_minX)]).

    
jmethod('JcMeteredGameObject', i, jm_getMaxX, [],
    [nop,
        ret(fld(this, f_maxX))]).

    
jmethod('JcMeteredGameObject', i, jm_setMaxX, [l_maxX],
    [nop,
        set(fld(this, f_maxX), l_maxX)]).

    
jmethod('JcMeteredGameObject', i, jm_getY, [],
    [nop,
        ret(fld(this, f_y))]).

    
jmethod('JcMeteredGameObject', i, jm_setY, [l_y],
    [nop,
        set(fld(this, f_y), l_y)]).

    
jmethod('JcMeteredGameObject', i, jm_getSize, [],
    [nop,
        ret(fld(this, f_size))]).

    
jmethod('JcMeteredGameObject', i, jm_setSize, [l_size],
    [nop,
        set(fld(this, f_size), l_size)]).

