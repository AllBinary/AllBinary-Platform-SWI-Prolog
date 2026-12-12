% Generated Code Do Not Modify

jclass('JcCaptionAnimationHelper', 'JcCaptionAnimationHelperBase', [], [f_timeHelper = null, f_textAnimation = null, f_captionAnimation = null, f_animation = null], [], 'org.allbinary.animation.caption', class).

jmethod('JcCaptionAnimationHelper', s, jclinit, [],
    [nop,
        do(scall('JcCaptionAnimationHelperBase', jclinit, []))]).

    
jmethod('JcCaptionAnimationHelper', s, jnew, [l_captionAnimation, l_captionDx, l_captionDy, l_dx, l_dy],
    [ret(alloc('JcCaptionAnimationHelper', jinit_JcCaptionAnimationHelper, [l_captionAnimation, l_captionDx, l_captionDy, l_dx, l_dy], false))]).

jmethod('JcCaptionAnimationHelper', i, jinit_JcCaptionAnimationHelper, [l_captionAnimation, l_captionDx, l_captionDy, l_dx, l_dy],
    [nop,
        do(nv(this, 'JcCaptionAnimationHelperBase', jinit_JcCaptionAnimationHelperBase, [])),
        set(fld(this, f_timeHelper), new('JcTimeDelayHelper', [620])),
        set(fld(this, f_textAnimation), new('JcTextAnimation', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), scall('JcAnimationBehavior', jm_getInstance, [])])),
        set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_captionAnimation), new('JcCaptionAnimation', [l_captionAnimation, fld(this, f_textAnimation), l_captionDx, l_captionDy, l_dx, l_dy]))]).

    
jmethod('JcCaptionAnimationHelper', i, jm_isShowing, [],
    [nop,
        if(eq(fld(this, f_animation), fld(this, f_captionAnimation)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcCaptionAnimationHelper', i, jm_tick, [],
    [nop,
        if(send(fld(this, f_timeHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
            set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))], [])]).

    
jmethod('JcCaptionAnimationHelper', i, jm_update, [l_message, l_basicColor],
    [nop,
        if(any([and(ne(l_basicColor, null), not(inst(l_basicColor, 'JcBasicColor')))]), [ret(sup(this, 'JcCaptionAnimationHelperBase', jm_update, [l_message, l_basicColor]))], []),
        do(send(fld(this, f_textAnimation), jm_setBasicColorP, [l_basicColor])),
        do(send(fld(this, f_textAnimation), jm_setText, [l_message])),
        set(fld(this, f_animation), fld(this, f_captionAnimation)),
        do(send(fld(this, f_timeHelper), jm_setStartTimeTNT, []))]).

    
jmethod('JcCaptionAnimationHelper', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCaptionAnimationHelperBase', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_animation), jm_paintXY, [l_graphics, l_x, l_y]))]).

