% Generated Code Do Not Modify

jclass('JcAngleFactory', 'JObject', [], [f_logUtil = null, f_TOTAL_ANGLE = 0, f_QUARTER_TOTAL_ANGLE = 0, f_angleArray = null, f_NEGATIVE_ONE = 0, f_NOT_ANGLE = null, f_DOWN = null, f_UP = null, f_LEFT = null, f_RIGHT = null, f_frameUtil = null], ['instance' = null], 'org.allbinary.math', class).

jmethod('JcAngleFactory', s, jclinit, [],
    [nop,
        set(sf('JcAngleFactory', 'instance'), new('JcAngleFactory', []))]).

    
jmethod('JcAngleFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAngleFactory', 'instance'))]).

    
jmethod('JcAngleFactory', s, jnew, [],
    [ret(alloc('JcAngleFactory', jinit_JcAngleFactory, [], false))]).

jmethod('JcAngleFactory', i, jinit_JcAngleFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_TOTAL_ANGLE), 360),
        set(fld(this, f_QUARTER_TOTAL_ANGLE), 90),
        set(fld(this, f_angleArray), newarr([conv(i, fld(this, f_TOTAL_ANGLE))], null)),
        set(fld(this, f_NEGATIVE_ONE), conv(s, neg(i, 1))),
        set(fld(this, f_NOT_ANGLE), new('JcNamedAngle', [fld(this, f_NEGATIVE_ONE), fld(scall('JcCommonStrings', jm_getInstance, []), f_EMPTY)])),
        set(fld(this, f_frameUtil), scall('JcFrameUtil', jm_getInstance, [])),
        local(l_commonPhoneStrings, scall('JcCommonPhoneStrings', jm_getInstance, [])),
        local(l_total, conv(s, alen(fld(this, f_angleArray)))),
        set(fld(this, f_UP), new('JcNamedAngle', [conv(s, 0), fld(l_commonPhoneStrings, f_UP)])),
        set(idx(fld(this, f_angleArray), 0), fld(this, f_UP)),
        for([local(l_index, 1)], cmp(lt, l_index, 90), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_angleArray), l_index), new('JcAngle', [conv(s, l_index)]))]),
        set(fld(this, f_RIGHT), new('JcNamedAngle', [conv(s, 90), fld(l_commonPhoneStrings, f_RIGHT)])),
        set(idx(fld(this, f_angleArray), 90), fld(this, f_RIGHT)),
        for([local(l_index, 91)], cmp(lt, l_index, 180), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_angleArray), l_index), new('JcAngle', [conv(s, l_index)]))]),
        set(fld(this, f_DOWN), new('JcNamedAngle', [conv(s, 180), fld(l_commonPhoneStrings, f_DOWN)])),
        set(idx(fld(this, f_angleArray), 180), fld(this, f_DOWN)),
        for([local(l_index, 181)], cmp(lt, l_index, 270), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_angleArray), l_index), new('JcAngle', [conv(s, l_index)]))]),
        set(fld(this, f_LEFT), new('JcNamedAngle', [conv(s, 270), fld(l_commonPhoneStrings, f_LEFT)])),
        set(idx(fld(this, f_angleArray), 270), fld(this, f_LEFT)),
        for([local(l_index, 271)], cmp(lt, l_index, conv(i, l_total)), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_angleArray), l_index), new('JcAngle', [conv(s, l_index)]))])]).

    
jmethod('JcAngleFactory', i, jm_getAt, [l_index],
    [nop,
        local(l_adjustedIndex, send(fld(this, f_frameUtil), jm_adjustAngleToFrameAngle, [l_index])),
        ret(idx(fld(this, f_angleArray), l_adjustedIndex))]).

    
jmethod('JcAngleFactory', i, jm_getClosestDirection, [l_angle],
    [nop,
        if(or(and(cmp(ge, l_angle, 315), cmp(lt, l_angle, 360)), and(cmp(ge, l_angle, 0), cmp(lt, l_angle, 45))), [
            ret(fld(this, f_UP))], [
            if(and(cmp(ge, l_angle, 45), cmp(lt, l_angle, 135)), [
            ret(fld(this, f_RIGHT))], [
            if(and(cmp(ge, l_angle, 135), cmp(lt, l_angle, 225)), [
            ret(fld(this, f_DOWN))], [
            if(and(cmp(ge, l_angle, 225), cmp(lt, l_angle, 315)), [
            ret(fld(this, f_LEFT))], [])])])]),
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcAngleFactory', i, jm_getGeneralDirection, [],
    [nop,
        ret(fld(this, f_NOT_ANGLE))]).

    
jmethod('JcAngleFactory', s, jm_main, [l_args],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_angleFactory, scall('JcAngleFactory', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, 360), [do(pre(l_index, i, 1))], [
            do(send(send(send(send(l_stringMaker, jm_appendint, [l_index]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_FORWARD_SLASH)]), jm_appendshort, [send(send(l_angleFactory, jm_getClosestDirection, [l_index]), jm_getValue, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]))]),
        do(send(scall('JcLogUtil', jm_getInstance, []), jm_putF, [send(l_stringMaker, jm_toString, []), "main", "main"]))]).

