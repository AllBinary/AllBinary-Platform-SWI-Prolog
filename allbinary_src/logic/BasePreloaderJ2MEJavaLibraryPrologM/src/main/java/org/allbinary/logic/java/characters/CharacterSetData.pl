% Generated Code Do Not Modify

jclass('JcCharacterSetData', 'JObject', [], [f_US_ASCII = null, f_ISO_8859_1 = null, f_UTF_8 = null, f_UTF_16 = null, f_UTF_16BE = null, f_UTF_16LE = null], ['instance' = null], 'org.allbinary.logic.java.characters', class).

jmethod('JcCharacterSetData', s, jclinit, [],
    [nop,
        set(sf('JcCharacterSetData', 'instance'), new('JcCharacterSetData', []))]).

    
jmethod('JcCharacterSetData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCharacterSetData', 'instance'))]).

    
jmethod('JcCharacterSetData', s, jnew, [],
    [ret(alloc('JcCharacterSetData', jinit_JcCharacterSetData, [], false))]).

jmethod('JcCharacterSetData', i, jinit_JcCharacterSetData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_US_ASCII), "US-ASCII"),
        set(fld(this, f_ISO_8859_1), "ISO-8859-1"),
        set(fld(this, f_UTF_8), "UTF-8"),
        set(fld(this, f_UTF_16), "UTF-16"),
        set(fld(this, f_UTF_16BE), "UTF-16BE"),
        set(fld(this, f_UTF_16LE), "UTF-16LE")]).

