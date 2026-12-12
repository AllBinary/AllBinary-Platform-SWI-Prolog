% Generated Code Do Not Modify

jclass('JcMusicManager', 'JObject', [], [f_PLAY = null, f_FOR = null, f_commonStrings = null, f_musicStrings = null, f_commonStateStrings = null, f_basicArrayListUtil = null, f_resourceUtil = null, f_androidServicesUtil = null, f_gameTickTimeDelayHelper = null, f_timeDelayHelper = null, f_timeDelayHelper2 = null, f_songList = null, f_currentSongSound = null, f_nextSongSound = null, f_leftVolume = 0, f_rightVolume = 0, f_musicServiceClass = null, f_currentIntent = null], [], 'org.allbinary.media.audio.music', class).

jmethod('JcMusicManager', s, jclinit, [],
    [nop]).

    
jmethod('JcMusicManager', s, jnew, [l_musicServiceClass, l_songList],
    [ret(alloc('JcMusicManager', jinit_JcMusicManager, [l_musicServiceClass, l_songList], false))]).

jmethod('JcMusicManager', i, jinit_JcMusicManager, [l_musicServiceClass, l_songList],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PLAY), "Play "),
        set(fld(this, f_FOR), " for: "),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_musicStrings), scall('JcMusicStrings', jm_getInstance, [])),
        set(fld(this, f_commonStateStrings), scall('JcCommonStateStrings', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_resourceUtil), scall('JcResourceUtil', jm_getInstance, [])),
        set(fld(this, f_androidServicesUtil), scall('JcAndroidServicesUtil', jm_getInstance, [])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_timeDelayHelper2), new('JcTimeDelayHelper', [1200])),
        set(fld(this, f_currentSongSound), scall('JcNoSound', jm_getInstance, [])),
        set(fld(this, f_nextSongSound), scall('JcNoSound', jm_getInstance, [])),
        set(fld(this, f_leftVolume), 100),
        set(fld(this, f_rightVolume), 100),
        do(scall('JcPreLogUtil', jm_put, [cat(str(fld(fld(this, f_commonStateStrings), f_CONTEXT)), str(send(fld(this, f_resourceUtil), jm_getContext, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_musicServiceClass), l_musicServiceClass),
        set(fld(this, f_currentIntent), new('JcIntent', [send(fld(this, f_resourceUtil), jm_getContext, []), l_musicServiceClass])),
        set(fld(this, f_songList), l_songList)]).

    
jmethod('JcMusicManager', i, jm_nextSong, [l_nextSongSound, l_leftVolume, l_rightVolume],
    [nop,
        if(eq(l_nextSongSound, null), [
            set(l_nextSongSound, scall('JcNoSound', jm_getInstance, []))], []),
        set(fld(this, f_nextSongSound), l_nextSongSound),
        set(fld(this, f_leftVolume), l_leftVolume),
        set(fld(this, f_rightVolume), l_rightVolume),
        do(send(this, jm_reset, []))]).

    
jmethod('JcMusicManager', i, jm_reset, [],
    [nop,
        set(fld(fld(this, f_timeDelayHelper), f_delay), 0)]).

    
jmethod('JcMusicManager', i, jm_process, [],
    [nop,
        if(eq(send(fld(this, f_songList), jm_size, []), 0), [
            ret], []),
        if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
            do(send(this, jm_startNewSong, [])),
            ret], []),
        if(send(fld(this, f_timeDelayHelper2), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
            if(send(fld(this, f_androidServicesUtil), jm_isServiceRunning, [send(fld(this, f_musicServiceClass), jm_getName, [])]), [], [
                do(send(this, jm_startNewSong, []))])], [])]).

    
jmethod('JcMusicManager', i, jm_show, [],
    [nop,
        for([local(l_index, send(fld(this, f_songList), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_sound, send(fld(this, f_songList), jm_get, [l_index])),
            local(l_duration, conv(l, send(l_sound, jm_getDuration, []))),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_PLAY)]), jm_append, [send(l_sound, jm_getResource, [])]), jm_append, [fld(this, f_FOR)]), jm_appendlong, [l_duration]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)]))])]).

    
jmethod('JcMusicManager', i, jm_startNewSong, [],
    [nop,
        try([
            do(send(send(fld(this, f_resourceUtil), jm_getContext, []), jm_stopService, [fld(this, f_currentIntent)])),
            if(eq(fld(this, f_nextSongSound), scall('JcNoSound', jm_getInstance, [])), [
                set(fld(this, f_currentSongSound), send(fld(this, f_basicArrayListUtil), jm_getRandom, [fld(this, f_songList)]))], [
                set(fld(this, f_currentSongSound), fld(this, f_nextSongSound)),
                set(fld(this, f_nextSongSound), scall('JcNoSound', jm_getInstance, []))]),
            local(l_duration, conv(l, send(fld(this, f_currentSongSound), jm_getDuration, []))),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_PLAY)]), jm_append, [send(fld(this, f_currentSongSound), jm_getResource, [])]), jm_append, [fld(this, f_FOR)]), jm_appendlong, [l_duration]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
            set(fld(fld(this, f_timeDelayHelper), f_delay), conv(i, l_duration)),
            do(send(fld(this, f_currentIntent), jm_putExtra, [fld(fld(this, f_musicStrings), f_SONG_EXTRA), send(send(fld(this, f_resourceUtil), jm_getResourceId, [send(fld(this, f_currentSongSound), jm_getResource, [])]), jm_intValue, [])])),
            do(send(fld(this, f_currentIntent), jm_putExtra, [fld(fld(this, f_musicStrings), f_LEFT_VOLUME), fld(this, f_leftVolume)])),
            do(send(fld(this, f_currentIntent), jm_putExtra, [fld(fld(this, f_musicStrings), f_RIGHT_VOLUME), fld(this, f_rightVolume)])),
            do(send(send(fld(this, f_resourceUtil), jm_getContext, []), jm_startService, [fld(this, f_currentIntent)]))], [c(['JcException'], l_e, [
            local(l_resource, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(ne(fld(this, f_currentSongSound), null), [
                set(l_resource, send(fld(this, f_currentSongSound), jm_getResource, []))], []),
            do(scall('JcPreLogUtil', jm_putOE, [cat(str(fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)), str(l_resource)), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

    
jmethod('JcMusicManager', i, jm_stop, [],
    [nop,
        do(send(send(fld(this, f_resourceUtil), jm_getContext, []), jm_stopService, [fld(this, f_currentIntent)]))]).

    
jmethod('JcMusicManager', s, jm_pause, [l_activity, l_musicServiceClass],
    [nop,
        local(l_commonStateStrings, scall('JcCommonStateStrings', jm_getInstance, [])),
        local(l_musicPauseIntent, new('JcIntent', [l_activity, l_musicServiceClass])),
        do(send(l_musicPauseIntent, jm_putExtra, [fld(l_commonStateStrings, f_ON_START_COMMAND), 1])),
        do(send(l_activity, jm_startService, [l_musicPauseIntent]))]).

    
jmethod('JcMusicManager', s, jm_resume, [l_activity, l_musicServiceClass],
    [nop,
        if(send(scall('JcAndroidServicesUtil', jm_getInstance, []), jm_isServiceRunning, [send(l_musicServiceClass, jm_getName, [])]), [
            local(l_commonStateStrings, scall('JcCommonStateStrings', jm_getInstance, [])),
            local(l_musicResumeIntent, new('JcIntent', [l_activity, l_musicServiceClass])),
            do(send(l_musicResumeIntent, jm_putExtra, [fld(l_commonStateStrings, f_ON_START_COMMAND), 2])),
            do(send(l_activity, jm_startService, [l_musicResumeIntent]))], [])]).

