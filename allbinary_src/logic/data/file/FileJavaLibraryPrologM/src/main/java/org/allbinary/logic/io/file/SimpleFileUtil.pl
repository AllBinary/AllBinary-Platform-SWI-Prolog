% Generated Code Do Not Modify

jclass('JcSimpleFileUtil', 'JObject', [], [f_logUtil = null, f_NULL_WRITER = null, f_NULL_READER = null, f_commonStrings = null, f_nullUtil = null, f_streamUtil = null], ['instance' = null], 'org.allbinary.logic.io.file', class).

jmethod('JcSimpleFileUtil', s, jclinit, [],
    [nop,
        set(sf('JcSimpleFileUtil', 'instance'), new('JcSimpleFileUtil', []))]).

jmethod('JcSimpleFileUtil', s, jnew, [],
    [ret(alloc('JcSimpleFileUtil', jinit_JcSimpleFileUtil, [], false))]).

jmethod('JcSimpleFileUtil', i, jinit_JcSimpleFileUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_NULL_WRITER), scall('JcSimpleFileUtil', jm_nullWriter, [])),
        set(fld(this, f_NULL_READER), scall('JcSimpleFileUtil', jm_nullReader, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_nullUtil), scall('JcNullUtil', jm_getInstance, [])),
        set(fld(this, f_streamUtil), scall('JcStreamUtil', jm_getInstance, []))]).

    
jmethod('JcSimpleFileUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSimpleFileUtil', 'instance'))]).

    
jmethod('JcSimpleFileUtil', s, jm_nullOutputStream, [],
    [nop,
        ret(sf('JcNullOutputStream', 'NULL_OUTPUT_STREAM'))]).

    
jmethod('JcSimpleFileUtil', s, jm_nullWriter, [],
    [nop,
        ret(sf('JcNullWriter', 'NULL_WRITER'))]).

    
jmethod('JcSimpleFileUtil', s, jm_nullReader, [],
    [nop,
        ret(sf('JcNullReader', 'NULL_READER'))]).

    
jmethod('JcSimpleFileUtil', i, jm_loadFileAsList, [l_inputStream, l_max, l_byteArray1],
    [nop,
        ret(send(this, jm_loadFileAsListReturnLine, [l_inputStream, l_max, l_byteArray1, 0]))]).

    
jmethod('JcSimpleFileUtil', i, jm_loadFileAsListReturnLine, [l_inputStream, l_max, l_byteArray1, l_includeReturnLine],
    [nop,
        local(l_stringList, new('JcBasicArrayListD', [])),
        if(eq(l_inputStream, null), [
            ret(l_stringList)], []),
        local(l_byteArray, fld(fld(this, f_nullUtil), f_NULL_BYTE_ARRAY)),
        try([
            local(l_outputStream2, new('JcByteArrayOutputStream', [l_max])),
            set(l_byteArray, send(fld(this, f_streamUtil), jm_getByteArray, [l_inputStream, l_outputStream2, l_byteArray1])),
            do(send(fld(this, f_streamUtil), jm_close, [l_inputStream]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_streamUtil), jm_close, [l_inputStream])),
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_ADD), l_e]))])], none),
        if(eq(l_byteArray, null), [
            ret(l_stringList)], []),
        local(l_size, alen(l_byteArray)),
        local(l_index, 0),
        local(l_startIndex, 0),
        local(l_returnLine, 0),
        while(cmp(lt, l_index, l_size), [
            set(l_startIndex, l_index),
            while(and(cmp(lt, l_index, bin(i, sub, l_size, 1)), ne(idx(l_byteArray, l_index), conv(b, 10))), [
                do(pre(l_index, i, 1))]),
            if(eq(l_includeReturnLine, 0), [
                if(and(cmp(gt, l_index, 0), eq(idx(l_byteArray, bin(i, sub, l_index, 1)), conv(b, 13))), [
                    set(l_returnLine, 1)], [
                    set(l_returnLine, 0)])], []),
            local(l_s, rt(newString, [l_byteArray, l_startIndex, bin(i, sub, bin(i, sub, bin(i, add, l_index, l_includeReturnLine), l_returnLine), l_startIndex)])),
            do(send(l_stringList, jm_add, [l_s])),
            do(pre(l_index, i, 1))]),
        ret(l_stringList)]).

    
jmethod('JcSimpleFileUtil', i, jm_createStringFromArrayOfStrings, [l_stringArray],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_size, alen(l_stringArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_stringMaker, jm_append, [idx(l_stringArray, l_index)]))]),
        ret(send(l_stringMaker, jm_toString, []))]).

