% Generated Code Do Not Modify

jclass('JcBaseMusicService', 'JcService', [], [f_logUtil = null, f_commonStrings = null, f_commonStateStrings = null, f_ALREADY_PLAYING = null, f_WAITING_FOR_MUSIC_TO_END = null, f_player = null, f_songId = 0, f_leftVolume = 0, f_rightVolume = 0], [], 'org.allbinary.media.audio.music', class).

jclass('JcBaseMusicService_MusicRunnable', 'JcARunnable', [], [f_baseMusicService = null, f_player = null, f_intent = null], [], 'org.allbinary.media.audio.music', class).

jmethod('JcBaseMusicService_MusicRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, []))]).

        
jmethod('JcBaseMusicService_MusicRunnable', s, jnew, [l_baseMusicService, l_player, l_intent],
    [ret(alloc('JcBaseMusicService_MusicRunnable', jinit_JcBaseMusicService_MusicRunnable, [l_baseMusicService, l_player, l_intent], false))]).

jmethod('JcBaseMusicService_MusicRunnable', i, jinit_JcBaseMusicService_MusicRunnable, [l_baseMusicService, l_player, l_intent],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, [])),
            set(fld(this, f_baseMusicService), l_baseMusicService),
            set(fld(this, f_player), l_player),
            set(fld(this, f_intent), l_intent)]).

        
jmethod('JcBaseMusicService_MusicRunnable', i, jm_run, [],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            local(l_commonStateStrings, scall('JcCommonStateStrings', jm_getInstance, [])),
            try([
                while(send(fld(this, f_player), jm_isPlaying, []), [
                    do(send(l_logUtil, jm_putF, [fld(fld(this, f_baseMusicService), f_WAITING_FOR_MUSIC_TO_END), this, fld(l_commonStateStrings, f_ON_START_COMMAND)])),
                    do(scall('JcThread', jm_sleep, [1200]))]),
                do(send(fld(this, f_baseMusicService), jm_onStartCommandIntent, [fld(this, f_intent)]))], [c(['JcException'], l_e, [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStateStrings, f_ON_START_COMMAND), l_e]))])], none)]).

jmethod('JcBaseMusicService', s, jclinit, [],
    [nop,
        do(scall('JcService', jclinit, []))]).

jmethod('JcBaseMusicService', s, jnew, [],
    [ret(alloc('JcBaseMusicService', jinit_JcBaseMusicService, [], false))]).

jmethod('JcBaseMusicService', i, jinit_JcBaseMusicService, [],
    [do(nv(this, 'JcService', jinit_JcService, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonStateStrings), scall('JcCommonStateStrings', jm_getInstance, [])),
        set(fld(this, f_ALREADY_PLAYING), "This is one song per music service"),
        set(fld(this, f_WAITING_FOR_MUSIC_TO_END), "Waiting for music to end"),
        set(fld(this, f_player), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER')),
        set(fld(this, f_songId), neg(i, 1)),
        set(fld(this, f_leftVolume), neg(i, 1)),
        set(fld(this, f_rightVolume), neg(i, 1))]).

    
jmethod('JcBaseMusicService', i, jm_onBind, [l_intent],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_BIND)])),
        ret(null)]).

    
jmethod('JcBaseMusicService', i, jm_onCreate, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_CREATE)]))]).

    
jmethod('JcBaseMusicService', i, jm_onDestroy, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_DESTROY)])),
        if(ne(fld(this, f_player), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER')), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_PAUSE)])),
            do(send(fld(this, f_player), jm_stop, [])),
            do(send(fld(this, f_player), jm_reset, [])),
            do(send(fld(this, f_player), jm_release, []))], [])]).

    
jmethod('JcBaseMusicService', i, jm_pause, [],
    [nop,
        if(ne(fld(this, f_player), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER')), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_PAUSE)])),
            do(send(fld(this, f_player), jm_pause, []))], [])]).

    
jmethod('JcBaseMusicService', i, jm_resume, [],
    [nop,
        if(and(ne(fld(this, f_player), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER')), not(send(fld(this, f_player), jm_isPlaying, []))), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_RESUME)])),
            do(send(fld(this, f_player), jm_start, []))], [])]).

    
jmethod('JcBaseMusicService', i, jm_start, [],
    [nop,
        set(fld(this, f_player), scall('JcMediaPlayer', jm_create, [this, fld(this, f_songId)])),
        do(send(fld(this, f_player), jm_setVolume, [bin(d, div, conv(d, fld(this, f_leftVolume)), 100.0), bin(d, div, conv(d, fld(this, f_rightVolume)), 100.0)])),
        do(send(fld(this, f_player), jm_setLooping, [false])),
        do(send(fld(this, f_player), jm_start, []))]).

    
jmethod('JcBaseMusicService', i, jm_onStart, [l_intent, l_startid],
    [nop,
        do(send(this, jm_onStartCommandIntent, [l_intent])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_START)]))]).

    
jmethod('JcBaseMusicService', i, jm_onStartCommand, [l_intent, l_flags, l_startId],
    [nop,
        do(send(this, jm_onStartCommandIntent, [l_intent])),
        ret(sf('JcService', 'START_STICKY'))]).

    
jmethod('JcBaseMusicService', i, jm_onStartCommandIntent, [l_intent],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStateStrings), f_ON_START_COMMAND)])),
        local(l_musicStrings, scall('JcMusicStrings', jm_getInstance, [])),
        if(ne(l_intent, null), [
            local(l_command, send(l_intent, jm_getIntExtra, [fld(fld(this, f_commonStateStrings), f_ON_START_COMMAND), neg(i, 1)])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_COMMAND_LABEL)), str(l_command)), this, fld(fld(this, f_commonStateStrings), f_ON_START_COMMAND)])),
            if(eq(l_command, 1), [
                do(send(this, jm_pause, [])),
                ret], [
                if(eq(l_command, 2), [
                do(send(this, jm_resume, [])),
                ret], [
                set(fld(this, f_songId), send(l_intent, jm_getIntExtra, [fld(l_musicStrings, f_SONG_EXTRA), neg(i, 1)])),
                set(fld(this, f_leftVolume), send(l_intent, jm_getIntExtra, [fld(l_musicStrings, f_LEFT_VOLUME), neg(i, 1)])),
                set(fld(this, f_rightVolume), send(l_intent, jm_getIntExtra, [fld(l_musicStrings, f_RIGHT_VOLUME), neg(i, 1)]))])])], [
            throw(new('JcRuntimeException', ["Started service without intent"]))]),
        if(ne(fld(this, f_songId), neg(i, 1)), [
            do(scall('JcSystem', jm_gc, [])),
            if(and(ne(fld(this, f_player), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER')), send(fld(this, f_player), jm_isPlaying, [])), [
                local(l_player, fld(this, f_player)),
                do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_ALREADY_PLAYING), this, fld(fld(this, f_commonStateStrings), f_ON_START_COMMAND)])),
                local(l_runnable, new('JcBaseMusicService_MusicRunnable', [this, l_player, l_intent])),
                local(l_thread, new('JcThread', [l_runnable])),
                do(send(l_thread, jm_start, [])),
                ret], []),
            do(send(this, jm_start, []))], [])]).

