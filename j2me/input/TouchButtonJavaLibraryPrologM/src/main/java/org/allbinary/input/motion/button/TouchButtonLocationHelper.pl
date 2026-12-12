% Generated Code Do Not Modify

jclass('JcTouchButtonLocationHelper', 'JObject', [], [f_totalColumns = 0, f_totalRows = 0, f_columnsRemainder = 0, f_rowsRemainder = 0, f_columnsRemainderHalf = 0, f_rowsRemainderHalf = 0], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonLocationHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcTouchButtonLocationHelper', s, jnew, [],
    [ret(alloc('JcTouchButtonLocationHelper', jinit_JcTouchButtonLocationHelper, [], false))]).

jmethod('JcTouchButtonLocationHelper', i, jinit_JcTouchButtonLocationHelper, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_buttonSize, fld(scall('JcCommonButtons', jm_getInstance, []), f_STANDARD_BUTTON_SIZE)),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_totalColumns), rt(math_round, [bin(d, div, conv(d, send(l_displayInfo, jm_getLastWidth, [])), conv(d, l_buttonSize))])),
        set(fld(this, f_totalRows), rt(math_round, [bin(d, div, conv(d, send(l_displayInfo, jm_getLastHeight, [])), conv(d, l_buttonSize))])),
        set(fld(this, f_columnsRemainder), bin(i, rem, send(l_displayInfo, jm_getLastWidth, []), l_buttonSize)),
        set(fld(this, f_columnsRemainderHalf), bin(i, shr, fld(this, f_columnsRemainder), 1)),
        set(fld(this, f_rowsRemainder), bin(i, rem, send(l_displayInfo, jm_getLastHeight, []), l_buttonSize)),
        set(fld(this, f_rowsRemainderHalf), bin(i, shr, fld(this, f_rowsRemainder), 1))]).

    
jmethod('JcTouchButtonLocationHelper', i, jm_getTotalColumns, [],
    [nop,
        ret(fld(this, f_totalColumns))]).

    
jmethod('JcTouchButtonLocationHelper', i, jm_getTotalRows, [],
    [nop,
        ret(fld(this, f_totalRows))]).

    
jmethod('JcTouchButtonLocationHelper', i, jm_getColumnsRemainder, [],
    [nop,
        ret(fld(this, f_columnsRemainder))]).

    
jmethod('JcTouchButtonLocationHelper', i, jm_getRowsRemainder, [],
    [nop,
        ret(fld(this, f_rowsRemainder))]).

    
jmethod('JcTouchButtonLocationHelper', i, jm_getColumnsRemainderHalf, [],
    [nop,
        ret(fld(this, f_columnsRemainderHalf))]).

    
jmethod('JcTouchButtonLocationHelper', i, jm_getRowsRemainderHalf, [],
    [nop,
        ret(fld(this, f_rowsRemainderHalf))]).

    
jmethod('JcTouchButtonLocationHelper', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["totalColumns: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_totalColumns)])),
        do(send(l_stringBuffer, jm_append, [" totalRows: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_totalRows)])),
        do(send(l_stringBuffer, jm_append, [" columnsRemainder: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_columnsRemainder)])),
        do(send(l_stringBuffer, jm_append, [" rowsRemainder: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_rowsRemainder)])),
        do(send(l_stringBuffer, jm_append, [" columnsRemainderHalf: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_columnsRemainderHalf)])),
        do(send(l_stringBuffer, jm_append, [" rowsRemainderHalf: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_rowsRemainderHalf)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

