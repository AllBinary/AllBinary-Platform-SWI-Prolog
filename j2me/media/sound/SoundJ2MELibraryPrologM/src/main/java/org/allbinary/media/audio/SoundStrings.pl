% Generated Code Do Not Modify

jclass('JcSoundStrings', 'JObject', [], [f_STOP_ALL = null, f_CLOSE_ALL = null, f_SOUND = null, f_INIT_SOUND = null, f_STOPPING_SOUND = null, f_CLOSING_SOUND = null], ['instance' = null], 'org.allbinary.media.audio', class).

jmethod('JcSoundStrings', s, jclinit, [],
    [nop,
        set(sf('JcSoundStrings', 'instance'), new('JcSoundStrings', []))]).

jmethod('JcSoundStrings', s, jnew, [],
    [ret(alloc('JcSoundStrings', jinit_JcSoundStrings, [], false))]).

jmethod('JcSoundStrings', i, jinit_JcSoundStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_STOP_ALL), "stopAll"),
        set(fld(this, f_CLOSE_ALL), "closeAll"),
        set(fld(this, f_SOUND), " Sound: "),
        set(fld(this, f_INIT_SOUND), "Initializing Sound: "),
        set(fld(this, f_STOPPING_SOUND), "Stopping Sound: "),
        set(fld(this, f_CLOSING_SOUND), "Closing Sound: ")]).

    
jmethod('JcSoundStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSoundStrings', 'instance'))]).

