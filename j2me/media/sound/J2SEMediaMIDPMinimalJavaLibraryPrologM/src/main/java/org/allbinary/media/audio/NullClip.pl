% Generated Code Do Not Modify

jclass('JcNullClip', 'JObject', ['JcClip'], [], ['NULL_CONTROL' = null], 'org.allbinary.media.audio', class).

jmethod('JcNullClip', s, jclinit, [],
    [nop,
        set(sf('JcNullClip', 'NULL_CONTROL'), new('JcNullJ2SEControl', [fld(sf('JcBooleanControl', 'Type'), f_MUTE)]))]).

jmethod('JcNullClip', s, jnew, [],
    [ret(alloc('JcNullClip', jinit_JcNullClip, [], false))]).

jmethod('JcNullClip', i, jinit_JcNullClip, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullClip', i, jm_open, [l_format, l_data, l_offset, l_bufferSize],
    [nop]).

    
jmethod('JcNullClip', i, jm_open, [l_stream],
    [nop]).

    
jmethod('JcNullClip', i, jm_getFrameLength, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullClip', i, jm_getMicrosecondLength, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullClip', i, jm_setFramePosition, [l_frames],
    [nop]).

    
jmethod('JcNullClip', i, jm_setMicrosecondPosition, [l_microseconds],
    [nop]).

    
jmethod('JcNullClip', i, jm_setLoopPoints, [l_start, l_end],
    [nop]).

    
jmethod('JcNullClip', i, jm_loop, [l_count],
    [nop]).

    
jmethod('JcNullClip', i, jm_drain, [],
    [nop]).

    
jmethod('JcNullClip', i, jm_flush, [],
    [nop]).

    
jmethod('JcNullClip', i, jm_start, [],
    [nop]).

    
jmethod('JcNullClip', i, jm_stop, [],
    [nop]).

    
jmethod('JcNullClip', i, jm_isRunning, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullClip', i, jm_isActive, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullClip', i, jm_getFormat, [],
    [nop,
        ret(sf('JcNullAudioFormat', 'NULL_AUDIO_FORMAT'))]).

    
jmethod('JcNullClip', i, jm_getBufferSize, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullClip', i, jm_available, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullClip', i, jm_getFramePosition, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullClip', i, jm_getLongFramePosition, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullClip', i, jm_getMicrosecondPosition, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullClip', i, jm_getLevel, [],
    [nop,
        ret(0.0)]).

    
jmethod('JcNullClip', i, jm_getLineInfo, [],
    [nop,
        ret(new('JcInfo', [send(this, jm_getClass, []), sf('JcNullAudioFormat', 'NULL_AUDIO_FORMAT')]))]).

    
jmethod('JcNullClip', i, jm_open, [],
    [nop]).

    
jmethod('JcNullClip', i, jm_close, [],
    [nop]).

    
jmethod('JcNullClip', i, jm_isOpen, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullClip', i, jm_getControls, [],
    [nop,
        ret(newarr([0], null))]).

    
jmethod('JcNullClip', i, jm_isControlSupported, [l_control],
    [nop,
        ret(false)]).

    
jmethod('JcNullClip', i, jm_getControl, [l_control],
    [nop,
        ret(sf('JcNullClip', 'NULL_CONTROL'))]).

    
jmethod('JcNullClip', i, jm_addLineListener, [l_listener],
    [nop]).

    
jmethod('JcNullClip', i, jm_removeLineListener, [l_listener],
    [nop]).

