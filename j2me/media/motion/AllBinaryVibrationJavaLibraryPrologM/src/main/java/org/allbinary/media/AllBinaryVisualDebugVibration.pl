% Generated Code Do Not Modify

jclass('JcAllBinaryVisualDebugVibration', 'JcAllBinaryVibrationME', ['JcUpdateMyFontInterface'], [f_displayInfoSingleton = null, f_timeDelayHelper = null, f_VIBRATING = null, f_myFontProcessor = null, f_anchor = 0, f_width = 0], [], 'org.allbinary.media', class).

jmethod('JcAllBinaryVisualDebugVibration', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryVibrationME', jclinit, []))]).

jmethod('JcAllBinaryVisualDebugVibration', s, jnew, [],
    [ret(alloc('JcAllBinaryVisualDebugVibration', jinit_JcAllBinaryVisualDebugVibration, [], false))]).

jmethod('JcAllBinaryVisualDebugVibration', i, jinit_JcAllBinaryVisualDebugVibration, [],
    [do(nv(this, 'JcAllBinaryVibrationME', jinit_JcAllBinaryVibrationME, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [sf('JcInteger', 'MAX_VALUE')])),
        set(fld(this, f_VIBRATING), "Vibrating"),
        set(fld(this, f_myFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcAllBinaryVisualDebugVibration', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        set(fld(this, f_width), send(l_font, jm_stringWidth, [fld(this, f_VIBRATING)])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcAllBinaryVisualDebugVibration', i, jm_vibrate, [l_duration, l_type, l_volume],
    [nop,
        set(fld(fld(this, f_timeDelayHelper), f_delay), l_duration)]).

    
jmethod('JcAllBinaryVisualDebugVibration', i, jm_paint, [l_graphics],
    [nop,
        if(send(fld(this, f_timeDelayHelper), jm_isTimeTNT, []), [
            set(fld(fld(this, f_timeDelayHelper), f_delay), sf('JcInteger', 'MAX_VALUE')),
            do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
            do(send(l_graphics, jm_drawString, [fld(this, f_VIBRATING), bin(i, sub, send(fld(this, f_displayInfoSingleton), jm_getLastHalfWidth, []), bin(i, shr, fld(this, f_width), 1)), 0, fld(this, f_anchor)]))], [])]).

