% Generated Code Do Not Modify

jclass('JcMusicManager', 'JObject', [], [f_commonStrings = null, f_commonSeps = null, f_basicArrayListUtil = null, f_gameTickTimeDelayHelper = null, f_playerStateUtil = null, f_timeDelayHelper = null, f_playerListener = null, f_PLAY = null, f_SONG = null, f_NEXT_SONG = null, f_STOPPING = null, f_ENDING = null, f_WAITING_FOR_MEDIA_TO_END = null, f_ALREADY_PLAYING = null, f_ALREADY_ENDED = null, f_songList = null, f_currentSongSound = null, f_nextSongSound = null, f_reset = false, f_noDuration = false, f_stopped = false], [], 'org.allbinary.media.audio.music', class).

jclass('JcMusicManager_MusicManagerPlayerListener', 'JObject', ['JcPlayerListener'], [f_musicManager = null], [], 'org.allbinary.media.audio.music', class).

jmethod('JcMusicManager_MusicManagerPlayerListener', s, jclinit, [],
    [nop]).

        
jmethod('JcMusicManager_MusicManagerPlayerListener', s, jnew, [l_musicManager],
    [ret(alloc('JcMusicManager_MusicManagerPlayerListener', jinit_JcMusicManager_MusicManagerPlayerListener, [l_musicManager], true))]).

jmethod('JcMusicManager_MusicManagerPlayerListener', i, jinit_JcMusicManager_MusicManagerPlayerListener, [l_musicManager],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
            set(fld(this, f_musicManager), l_musicManager)]).

        
jmethod('JcMusicManager_MusicManagerPlayerListener', i, jm_playerUpdate, [l_player, l_event, l_eventData],
    [nop,
            do(scall('JcPreLogUtil', jm_put, [l_event, this, fld(fld(fld(this, f_musicManager), f_commonStrings), f_PROCESS)])),
            if(or(or(eq(l_event, sf('JcPlayerListener', 'END_OF_MEDIA')), eq(l_event, sf('JcPlayerListener', 'STOPPED'))), eq(l_event, sf('JcPlayerListener', 'CLOSED'))), [
                do(send(fld(this, f_musicManager), jm_reset, []))], [])]).

jmethod('JcMusicManager', s, jclinit, [],
    [nop]).

    
jmethod('JcMusicManager', s, jnew, [l_musicServiceClass, l_songList],
    [ret(alloc('JcMusicManager', jinit_JcMusicManager, [l_musicServiceClass, l_songList], false))]).

jmethod('JcMusicManager', i, jinit_JcMusicManager, [l_musicServiceClass, l_songList],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_playerStateUtil), scall('JcPlayerStateUtil', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_playerListener), newouter(this, 'JcMusicManager_MusicManagerPlayerListener', [this])),
        set(fld(this, f_PLAY), "Play "),
        set(fld(this, f_SONG), " for: "),
        set(fld(this, f_NEXT_SONG), cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_NEXT)), str(" Song: "))),
        set(fld(this, f_STOPPING), "Stopping Current Song: "),
        set(fld(this, f_ENDING), "Ending Current Song: "),
        set(fld(this, f_WAITING_FOR_MEDIA_TO_END), "Waiting for media to end"),
        set(fld(this, f_ALREADY_PLAYING), "Already Playing: "),
        set(fld(this, f_ALREADY_ENDED), "Last Song already ended: "),
        set(fld(this, f_currentSongSound), scall('JcNoSound', jm_getInstance, [])),
        set(fld(this, f_nextSongSound), scall('JcNoSound', jm_getInstance, [])),
        set(fld(this, f_stopped), true),
        set(fld(this, f_songList), l_songList)]).

    
jmethod('JcMusicManager', i, jm_startNewSong, [],
    [nop,
        if(eq(fld(this, f_nextSongSound), scall('JcNoSound', jm_getInstance, [])), [
            local(l_randomSongSound, send(fld(this, f_basicArrayListUtil), jm_getRandom, [fld(this, f_songList)])),
            do(send(this, jm_nextSong, [l_randomSongSound, 0, 0]))], []),
        do(send(this, jm_process, []))]).

    
jmethod('JcMusicManager', i, jm_nextSong, [l_nextSongSound, l_leftVolume, l_rightVolume],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_NEXT_SONG)]), jm_append, [send(l_nextSongSound, jm_getResource, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        set(fld(this, f_nextSongSound), l_nextSongSound),
        do(send(this, jm_reset, [])),
        set(fld(this, f_stopped), false)]).

    
jmethod('JcMusicManager', i, jm_reset, [],
    [nop,
        set(fld(this, f_reset), true)]).

    
jmethod('JcMusicManager', i, jm_process, [],
    [nop,
        try([
            if(fld(this, f_stopped), [
                ret], []),
            if(eq(send(fld(this, f_songList), jm_size, []), 0), [
                ret], []),
            if(or(and(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), not(fld(this, f_noDuration))), fld(this, f_reset)), [
                set(fld(this, f_reset), false),
                set(fld(this, f_noDuration), false),
                local(l_endingCurrentSongSound, fld(this, f_currentSongSound)),
                local(l_nextSongSound, fld(this, f_nextSongSound)),
                set(fld(this, f_nextSongSound), scall('JcNoSound', jm_getInstance, [])),
                if(eq(l_nextSongSound, scall('JcNoSound', jm_getInstance, [])), [
                    set(fld(this, f_currentSongSound), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getRandom, [fld(this, f_songList)]))], [
                    set(fld(this, f_currentSongSound), l_nextSongSound)]),
                local(l_startingCurrentSongSound, fld(this, f_currentSongSound)),
                local(l_duration, conv(l, send(fld(this, f_currentSongSound), jm_getDuration, []))),
                set(fld(fld(this, f_timeDelayHelper), f_delay), conv(i, l_duration)),
                if(cmp(le, l_duration, 0), [
                    local(l_NO_DURATION_FOR, "No Duration for: "),
                    do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [l_NO_DURATION_FOR]), jm_append, [send(fld(this, f_currentSongSound), jm_getResource, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
                    do(send(send(fld(this, f_currentSongSound), jm_getPlayerP, []), jm_addPlayerListener, [fld(this, f_playerListener)])),
                    set(fld(this, f_noDuration), true)], []),
                if(ne(l_endingCurrentSongSound, scall('JcNoSound', jm_getInstance, [])), [
                    if(and(eq(l_endingCurrentSongSound, l_startingCurrentSongSound), eq(send(send(l_endingCurrentSongSound, jm_getPlayerP, []), jm_getState, []), sf('JcPlayer', 'STARTED'))), [
                        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_ALREADY_PLAYING)]), jm_append, [send(l_endingCurrentSongSound, jm_getResource, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
                        do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_STOPPING)]), jm_append, [send(l_endingCurrentSongSound, jm_getResource, [])]), jm_append, [fld(this, f_SONG)]), jm_appendlong, [l_duration]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
                        do(send(send(l_endingCurrentSongSound, jm_getPlayerP, []), jm_stop, [])),
                        do(send(this, jm_waitForStateChange, [l_endingCurrentSongSound, l_startingCurrentSongSound]))], [
                        if(eq(send(send(l_endingCurrentSongSound, jm_getPlayerP, []), jm_getState, []), sf('JcPlayer', 'STARTED')), [
                            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_STOPPING)]), jm_append, [send(l_endingCurrentSongSound, jm_getResource, [])]), jm_append, [fld(this, f_SONG)]), jm_appendlong, [l_duration]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
                            do(send(send(l_endingCurrentSongSound, jm_getPlayerP, []), jm_stop, [])),
                            do(send(this, jm_waitForStateChange, [l_endingCurrentSongSound, l_startingCurrentSongSound]))], [
                            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_ALREADY_ENDED)]), jm_append, [fld(this, f_PLAY)]), jm_append, [send(l_startingCurrentSongSound, jm_getResource, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
                            if(scall('JcAvianUtil', jm_isAvian, []), [
                                do(send(send(l_endingCurrentSongSound, jm_getPlayerP, []), jm_stop, [])),
                                do(send(send(l_startingCurrentSongSound, jm_getPlayerP, []), jm_stop, []))], []),
                            do(send(send(l_startingCurrentSongSound, jm_getPlayerP, []), jm_start, []))])])], [
                    do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_PLAY)]), jm_append, [send(fld(this, f_currentSongSound), jm_getResource, [])]), jm_append, [fld(this, f_SONG)]), jm_appendlong, [l_duration]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
                    do(send(send(fld(this, f_currentSongSound), jm_getPlayerP, []), jm_start, []))])], [])], [c(['JcException'], l_e, [
            local(l_resource, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(ne(fld(this, f_currentSongSound), scall('JcNoSound', jm_getInstance, [])), [
                set(l_resource, send(fld(this, f_currentSongSound), jm_getResource, []))], []),
            do(scall('JcPreLogUtil', jm_putOE, [cat(str(fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)), str(l_resource)), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

    
jmethod('JcMusicManager', i, jm_waitForStateChange, [l_endingCurrentSongSound, l_startingCurrentSongSound],
    [nop,
        while(eq(send(send(l_endingCurrentSongSound, jm_getPlayerP, []), jm_getState, []), sf('JcPlayer', 'STARTED')), [
            do(scall('JcPreLogUtil', jm_put, [fld(this, f_WAITING_FOR_MEDIA_TO_END), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
            do(scall('JcThread', jm_sleep, [100]))]),
        do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [send(fld(this, f_playerStateUtil), jm_convert, [send(send(l_endingCurrentSongSound, jm_getPlayerP, []), jm_getState, [])])]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [fld(this, f_PLAY)]), jm_append, [send(l_startingCurrentSongSound, jm_getResource, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        do(send(send(l_startingCurrentSongSound, jm_getPlayerP, []), jm_start, []))]).

    
jmethod('JcMusicManager', i, jm_stop, [],
    [nop,
        try([
            local(l_currentSongSound, fld(this, f_currentSongSound)),
            if(ne(l_currentSongSound, scall('JcNoSound', jm_getInstance, [])), [
                set(fld(this, f_stopped), true),
                do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_ENDING)]), jm_append, [send(l_currentSongSound, jm_getResource, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
                do(send(send(l_currentSongSound, jm_getPlayerP, []), jm_stop, []))], []),
            do(send(fld(this, f_timeDelayHelper), jm_setStartTime, [0])),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_END)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_currentSongSound])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_END)]))], [c(['JcException'], l_e, [
            local(l_resource, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(ne(fld(this, f_currentSongSound), scall('JcNoSound', jm_getInstance, [])), [
                set(l_resource, send(fld(this, f_currentSongSound), jm_getResource, []))], []),
            do(scall('JcPreLogUtil', jm_putOE, [cat(str(fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)), str(l_resource)), this, fld(fld(this, f_commonStrings), f_END), l_e]))])], none)]).

