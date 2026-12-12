% Generated Code Do Not Modify

jclass('JcProfilingRefreshHelper', 'JcAndroidGameStatistics', [], [f_firstTime = false, f_bestFrameProcessingTime = 0, f_worstFrameProcessingTime = 0, f_frameProcessingTimeElapsed = 0], ['instance' = null], 'org.allbinary.canvas', class).

jmethod('JcProfilingRefreshHelper', s, jclinit, [],
    [nop,
        do(scall('JcAndroidGameStatistics', jclinit, [])),
        set(sf('JcProfilingRefreshHelper', 'instance'), new('JcProfilingRefreshHelper', []))]).

    
jmethod('JcProfilingRefreshHelper', s, jm_getInstance, [],
    [nop,
        ret(sf('JcProfilingRefreshHelper', 'instance'))]).

    
jmethod('JcProfilingRefreshHelper', s, jnew, [],
    [ret(alloc('JcProfilingRefreshHelper', jinit_JcProfilingRefreshHelper, [], false))]).

jmethod('JcProfilingRefreshHelper', i, jinit_JcProfilingRefreshHelper, [],
    [nop,
        do(nv(this, 'JcAndroidGameStatistics', jinit_JcAndroidGameStatistics, [])),
        set(fld(this, f_firstTime), true)]).

    
jmethod('JcProfilingRefreshHelper', i, jm_initView, [l_view],
    [nop,
        do(sup(this, 'JcAndroidGameStatistics', jm_initView, [l_view])),
        set(fld(this, f_frameProcessingTimeElapsed), send(send(this, jm_getTimeDelayHelper, []), jm_getStartTime, [])),
        set(fld(this, f_bestFrameProcessingTime), sf('JcInteger', 'MAX_VALUE')),
        set(fld(this, f_worstFrameProcessingTime), 0)]).

    
jmethod('JcProfilingRefreshHelper', i, jm_nextFrame, [],
    [nop,
        set(fld(this, f_frameProcessingTimeElapsed), bin(l, sub, rt(currentTimeMillis, []), fld(this, f_frameProcessingTimeElapsed))),
        if(ne(fld(this, f_firstTime), true), [
            if(cmp(gt, fld(this, f_frameProcessingTimeElapsed), conv(l, fld(this, f_worstFrameProcessingTime))), [
                set(fld(this, f_worstFrameProcessingTime), conv(i, fld(this, f_frameProcessingTimeElapsed)))], []),
            if(cmp(lt, fld(this, f_frameProcessingTimeElapsed), conv(l, fld(this, f_bestFrameProcessingTime))), [
                set(fld(this, f_bestFrameProcessingTime), conv(i, fld(this, f_frameProcessingTimeElapsed)))], [])], [
            set(fld(this, f_firstTime), false)]),
        do(sup(this, 'JcAndroidGameStatistics', jm_nextFrame, []))]).

    
jmethod('JcProfilingRefreshHelper', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [sup(this, 'JcAndroidGameStatistics', jm_toString, [])]), jm_append, [" Worst: "]), jm_appendint, [fld(this, f_worstFrameProcessingTime)]), jm_append, [" Best: "]), jm_appendint, [fld(this, f_bestFrameProcessingTime)]), jm_toString, []))]).

