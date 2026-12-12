% Generated Code Do Not Modify

jclass('JcAndroidGameStatistics', 'JcBaseGameStatistics', [], [f_view = null, f_totalOnDraws = 0, f_ANDROID_STRING_ARRAY = null, f_TOTAL_ONDRAWS = null, f_ONDRAWS_RATE = null], [], 'org.allbinary.canvas', class).

jmethod('JcAndroidGameStatistics', s, jclinit, [],
    [nop,
        do(scall('JcBaseGameStatistics', jclinit, []))]).

    
jmethod('JcAndroidGameStatistics', s, jnew, [],
    [ret(alloc('JcAndroidGameStatistics', jinit_JcAndroidGameStatistics, [], false))]).

jmethod('JcAndroidGameStatistics', i, jinit_JcAndroidGameStatistics, [],
    [nop,
        do(nv(this, 'JcBaseGameStatistics', jinit_JcBaseGameStatistics, [])),
        set(fld(this, f_view), sf('JcBaseViewWrapper', 'NULL_VIEW_WRAPPER')),
        set(fld(this, f_ANDROID_STRING_ARRAY), newarr([14], null)),
        set(fld(this, f_TOTAL_ONDRAWS), " Total onDraws: "),
        set(fld(this, f_ONDRAWS_RATE), " onDraws(/10) Sec: "),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_ANDROID_STRING_ARRAY))), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_ANDROID_STRING_ARRAY), l_index), fld(l_stringUtil, f_EMPTY_STRING))])]).

    
jmethod('JcAndroidGameStatistics', i, jm_initView, [l_view],
    [nop,
        do(sup(this, 'JcBaseGameStatistics', jm_init, [])),
        set(fld(this, f_view), new('JcViewWrapper', [l_view])),
        set(fld(this, f_totalOnDraws), 0)]).

    
jmethod('JcAndroidGameStatistics', i, jm_process, [],
    [nop,
        do(send(fld(this, f_view), jm_postInvalidate, []))]).

    
jmethod('JcAndroidGameStatistics', i, jm_nextOnDraw, [],
    [nop,
        do(pre(fld(this, f_totalOnDraws), l, 1))]).

    
jmethod('JcAndroidGameStatistics', i, jm_toStringArray, [],
    [nop,
        local(l_stringArray, sup(this, 'JcBaseGameStatistics', jm_toStringArray, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_stringArray)), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_ANDROID_STRING_ARRAY), l_index), idx(l_stringArray, l_index))]),
        local(l_totalTime, send(send(this, jm_getTimeDelayHelper, []), jm_getElapsed, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)])),
        set(l_totalTime, bin(l, div, l_totalTime, 10000)),
        set(idx(fld(this, f_ANDROID_STRING_ARRAY), 10), fld(this, f_TOTAL_ONDRAWS)),
        set(idx(fld(this, f_ANDROID_STRING_ARRAY), 11), str(fld(this, f_totalOnDraws))),
        set(idx(fld(this, f_ANDROID_STRING_ARRAY), 12), fld(this, f_ONDRAWS_RATE)),
        set(idx(fld(this, f_ANDROID_STRING_ARRAY), 13), str(bin(l, div, fld(this, f_totalOnDraws), l_totalTime))),
        ret(fld(this, f_ANDROID_STRING_ARRAY))]).

    
jmethod('JcAndroidGameStatistics', i, jm_toString, [],
    [nop,
        local(l_totalTime, send(send(this, jm_getTimeDelayHelper, []), jm_getElapsed, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)])),
        set(l_totalTime, bin(l, div, l_totalTime, 1000)),
        if(cmp(gt, l_totalTime, 0), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [sup(this, 'JcBaseGameStatistics', jm_toStringAt, [l_totalTime])])),
            if(cmp(gt, fld(this, f_totalOnDraws), 0), [
                do(send(l_stringBuffer, jm_append, [fld(this, f_TOTAL_ONDRAWS)])),
                do(send(l_stringBuffer, jm_append, [str(fld(this, f_totalOnDraws))])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_ONDRAWS_RATE)])),
                local(l_drawsOverTime, str(bin(l, div, fld(this, f_totalOnDraws), l_totalTime))),
                do(send(l_stringBuffer, jm_append, [l_drawsOverTime]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [
            ret(fld(this, f_NOT))])]).

