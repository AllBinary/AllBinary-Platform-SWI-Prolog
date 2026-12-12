% Generated Code Do Not Modify

jclass('JcUpdateMyFontProperties', 'JObject', [], [f_actionStringArray = null, f_keymappingBeginWidthArray = null, f_actionStringDeltaXArray = null, f_inputDeltaXArray = null, f_sepArray = null, f_sepWidthArray = null, f_charHeight = 0], [], 'org.allbinary.game.paint.help', class).

jmethod('JcUpdateMyFontProperties', s, jclinit, [],
    [nop]).

jmethod('JcUpdateMyFontProperties', s, jnew, [],
    [ret(alloc('JcUpdateMyFontProperties', jinit_JcUpdateMyFontProperties, [], false))]).

jmethod('JcUpdateMyFontProperties', i, jinit_JcUpdateMyFontProperties, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_actionStringArray), send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, [])),
        set(fld(this, f_keymappingBeginWidthArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY)),
        set(fld(this, f_actionStringDeltaXArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY)),
        set(fld(this, f_inputDeltaXArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY)),
        set(fld(this, f_sepArray), fld(scall('JcStringUtil', jm_getInstance, []), f_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS)),
        set(fld(this, f_sepWidthArray), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY))]).

