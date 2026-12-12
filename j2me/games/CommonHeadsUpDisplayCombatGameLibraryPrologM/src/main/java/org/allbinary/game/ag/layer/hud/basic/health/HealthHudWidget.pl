% Generated Code Do Not Modify

jclass('JcHealthHudWidget', 'JcBasicHud', ['JcPaintableInterface', 'JcHealthListenerInterface'], [f_healthScale = 0, f_animationInterface = null, f_healthInterface = null, f_max = 0, f_xArray = null, f_gameTickTimeDelayHelper = null, f_timeDelayHelper = null, f_slowBeatTimeDelayHelper = null, f_mediumBeatTimeDelayHelper = null, f_fastBeatTimeDelayHelper = null], [], 'org.allbinary.game.ag.layer.hud.basic.health', class).

jmethod('JcHealthHudWidget', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcHealthHudWidget', s, jnew, [l_animationInterface, l_healthInterface, l_location, l_direction],
    [ret(alloc('JcHealthHudWidget', jinit_JcHealthHudWidget, [l_animationInterface, l_healthInterface, l_location, l_direction], false))]).

jmethod('JcHealthHudWidget', i, jinit_JcHealthHudWidget, [l_animationInterface, l_healthInterface, l_location, l_direction],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, 2, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper), sf('JcNoTimeDelayHelper', 'SINGLETON')),
        set(fld(this, f_slowBeatTimeDelayHelper), new('JcTimeDelayHelper', [1280])),
        set(fld(this, f_mediumBeatTimeDelayHelper), new('JcTimeDelayHelper', [640])),
        set(fld(this, f_fastBeatTimeDelayHelper), new('JcTimeDelayHelper', [320])),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_healthInterface), l_healthInterface),
        do(send(fld(this, f_healthInterface), jm_addListener, [this])),
        set(fld(this, f_healthScale), bin(i, add, bin(i, div, send(fld(this, f_healthInterface), jm_getMaxHealth, []), 6), 1)),
        do(send(this, jm_onHealthChange, [])),
        set(fld(this, f_updateMaxWidth), bin(i, mul, send(l_healthInterface, jm_getMaxHealth, []), 16)),
        set(fld(this, f_updateMaxHeight), 16),
        set(fld(this, f_xArray), newarr([30], 0)),
        do(send(this, jm_update, []))]).

    
jmethod('JcHealthHudWidget', i, jm_update, [],
    [nop,
        if(ne(fld(this, f_xArray), null), [
            for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_xArray))), [do(pre(l_index, i, 1))], [
                set(idx(fld(this, f_xArray), l_index), bin(i, add, send(this, jm_getX, []), bin(i, mul, l_index, 16)))])], [])]).

    
jmethod('JcHealthHudWidget', i, jm_setX, [l_x],
    [nop,
        do(sup(this, 'JcBasicHud', jm_setX, [l_x])),
        do(send(this, jm_update, []))]).

    
jmethod('JcHealthHudWidget', i, jm_onHealthChange, [],
    [nop,
        set(fld(this, f_max), bin(i, div, send(fld(this, f_healthInterface), jm_getHealth, []), fld(this, f_healthScale))),
        set(fld(this, f_timeDelayHelper), sf('JcNoTimeDelayHelper', 'SINGLETON')),
        if(and(cmp(le, fld(this, f_max), 1), send(fld(this, f_healthInterface), jm_isAlive, [])), [
            set(fld(this, f_max), 1),
            if(cmp(gt, bin(i, sub, fld(this, f_healthScale), send(fld(this, f_healthInterface), jm_getHealth, [])), bin(i, div, bin(i, mul, fld(this, f_healthScale), 2), 3)), [
                set(fld(this, f_timeDelayHelper), fld(this, f_slowBeatTimeDelayHelper))], [
                if(cmp(gt, bin(i, sub, fld(this, f_healthScale), send(fld(this, f_healthInterface), jm_getHealth, [])), bin(i, div, fld(this, f_healthScale), 3)), [
                set(fld(this, f_timeDelayHelper), fld(this, f_mediumBeatTimeDelayHelper))], [
                set(fld(this, f_timeDelayHelper), fld(this, f_fastBeatTimeDelayHelper))])])], [])]).

    
jmethod('JcHealthHudWidget', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_max)), [do(pre(l_index, i, 1))], [
            if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
                do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, idx(fld(this, f_xArray), l_index), send(this, jm_getY, [])]))], [])])]).

    
jmethod('JcHealthHudWidget', i, jm_paintThreed, [l_graphics],
    [nop]).

