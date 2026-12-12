% Generated Code Do Not Modify

jclass('JcMediaPlayerUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.media.audio', class).

jmethod('JcMediaPlayerUtil', s, jclinit, [],
    [nop,
        set(sf('JcMediaPlayerUtil', 'instance'), new('JcMediaPlayerUtil', []))]).

jmethod('JcMediaPlayerUtil', s, jnew, [],
    [ret(alloc('JcMediaPlayerUtil', jinit_JcMediaPlayerUtil, [], false))]).

jmethod('JcMediaPlayerUtil', i, jinit_JcMediaPlayerUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcMediaPlayerUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMediaPlayerUtil', 'instance'))]).

    
jmethod('JcMediaPlayerUtil', i, jm_waitForMediaPlayer, [l_mediaPlayer],
    [nop,
        local(l_MESSAGE, "Not Stopped Waiting"),
        local(l_METHOD_NAME, "wait"),
        local(l_index, 0),
        while(and(send(l_mediaPlayer, jm_isPlaying, []), cmp(lt, l_index, 50)), [
            do(send(fld(this, f_logUtil), jm_putF, [l_MESSAGE, this, l_METHOD_NAME])),
            do(scall('JcThread', jm_sleep, [100])),
            do(pre(l_index, i, 1))])]).

