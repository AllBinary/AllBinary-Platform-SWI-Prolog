% Generated Code Do Not Modify

jclass('JcLineReader', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_fileName = null, f_string = null, f_index = 0, f_idFile = null, f_idData = null], [], 'org.allbinary.logic.io', class).

jmethod('JcLineReader', s, jclinit, [],
    [nop]).

    
jmethod('JcLineReader', s, jnew, [l_fileName],
    [ret(alloc('JcLineReader', jinit_JcLineReader, [l_fileName], false))]).

jmethod('JcLineReader', i, jinit_JcLineReader, [l_fileName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_index), 0),
        try([
            local(l_bytes, newarr([100000], 0)),
            set(fld(this, f_fileName), l_fileName),
            set(fld(this, f_idFile), new('JcAbFileInputStream', [l_fileName])),
            do(send(fld(this, f_idFile), jm_read, [l_bytes])),
            set(fld(this, f_string), rt(newString, [l_bytes]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [cat(str("File: "), str(l_fileName)), this, "LineReader", l_e])),
            block([])])], none)]).

    
jmethod('JcLineReader', i, jm_hasNext, [],
    [nop,
        try([
            local(l_nextIndex, send(fld(this, f_string), jm_indexOf, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE), fld(this, f_index)])),
            if(eq(l_nextIndex, neg(i, 1)), [
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "hasNext", l_e])),
            block([]),
            ret(false)])], none)]).

    
jmethod('JcLineReader', i, jm_next, [],
    [nop,
        try([
            local(l_nextIndex, send(fld(this, f_string), jm_indexOf, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE), fld(this, f_index)])),
            if(eq(l_nextIndex, neg(i, 1)), [
                throw(new('JcException', ["next() should have been called first"]))], []),
            local(l_temp, send(fld(this, f_string), jm_substring, [fld(this, f_index), l_nextIndex])),
            set(fld(this, f_index), bin(i, add, l_nextIndex, 1)),
            ret(l_temp)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "next", l_e])),
            block([]),
            throw(l_e)])], none)]).

