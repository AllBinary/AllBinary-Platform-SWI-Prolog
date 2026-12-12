% Generated Code Do Not Modify

jclass('JcSmallInsert', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_fileName = null, f_string = null], [], 'org.allbinary.logic.io', class).

jmethod('JcSmallInsert', s, jclinit, [],
    [nop]).

    
jmethod('JcSmallInsert', s, jnew, [l_fileName],
    [ret(alloc('JcSmallInsert', jinit_JcSmallInsert, [l_fileName], false))]).

jmethod('JcSmallInsert', i, jinit_JcSmallInsert, [l_fileName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_fileName), l_fileName),
        set(fld(this, f_string), send(scall('JcAbFileSystem', jm_getInstance, []), jm_readAsString, [l_fileName]))]).

    
jmethod('JcSmallInsert', i, jm_atBeginning, [l_text],
    [nop,
        try([
            local(l_idFile, new('JcFileOutputStream', [fld(this, f_fileName)])),
            local(l_idOutData, new('JcDataOutputStream', [l_idFile])),
            do(send(l_idOutData, jm_writeBytes, [cat(str(l_text), str(fld(this, f_string)))])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insertAtBeginning", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcSmallInsert', i, jm_after, [l_text, l_after],
    [nop,
        try([
            local(l_index, send(fld(this, f_string), jm_indexOf, [l_after])),
            if(cmp(lt, l_index, 0), [
                do(rt(println, [str(cat(str(cat(str(cat(str("No such start: "), str(l_after))), str(" in: "))), str(fld(this, f_string))))])),
                ret(false)], []),
            set(l_index, bin(i, add, l_index, send(l_after, jm_length, []))),
            local(l_start, send(fld(this, f_string), jm_substring, [0, l_index])),
            local(l_end, send(fld(this, f_string), jm_substring, [bin(i, add, l_index, 1), send(fld(this, f_string), jm_length, [])])),
            local(l_idFile, new('JcFileOutputStream', [fld(this, f_fileName)])),
            local(l_idOutData, new('JcDataOutputStream', [l_idFile])),
            do(send(l_idOutData, jm_writeBytes, [cat(str(cat(str(l_start), str(l_text))), str(l_end))])),
            do(send(l_idOutData, jm_close, [])),
            do(send(l_idFile, jm_close, [])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "after", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcSmallInsert', i, jm_atEnd, [l_text],
    [nop,
        try([
            local(l_idFile, new('JcFileOutputStream', [fld(this, f_fileName)])),
            local(l_idOutData, new('JcDataOutputStream', [l_idFile])),
            do(send(l_idOutData, jm_writeBytes, [cat(str(fld(this, f_string)), str(l_text))])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insertAtEnd", l_e]))], []),
            ret(false)])], none)]).

