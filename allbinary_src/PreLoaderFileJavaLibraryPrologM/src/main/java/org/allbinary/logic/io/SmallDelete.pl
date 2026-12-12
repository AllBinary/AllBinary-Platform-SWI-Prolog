% Generated Code Do Not Modify

jclass('JcSmallDelete', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_fileName = null, f_string = null], [], 'org.allbinary.logic.io', class).

jmethod('JcSmallDelete', s, jclinit, [],
    [nop]).

    
jmethod('JcSmallDelete', s, jnew, [l_fileName],
    [ret(alloc('JcSmallDelete', jinit_JcSmallDelete, [l_fileName], false))]).

jmethod('JcSmallDelete', i, jinit_JcSmallDelete, [l_fileName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_fileName), l_fileName),
        set(fld(this, f_string), send(scall('JcAbFileSystem', jm_getInstance, []), jm_readAsString, [l_fileName]))]).

    
jmethod('JcSmallDelete', i, jm_deleteAtStart, [l_start, l_end],
    [nop,
        try([
            local(l_beginIndex, 0),
            local(l_endIndex, 0),
            set(l_beginIndex, send(fld(this, f_string), jm_indexOf, [l_start])),
            set(l_endIndex, send(fld(this, f_string), jm_indexOf, [l_end])),
            if(and(and(and(and(cmp(gt, l_endIndex, l_beginIndex), cmp(ge, l_beginIndex, 0)), cmp(ge, l_endIndex, 0)), cmp(lt, l_beginIndex, 10)), cmp(lt, l_endIndex, 525)), [
                local(l_text, send(fld(this, f_string), jm_substring, [l_endIndex, send(fld(this, f_string), jm_length, [])])),
                local(l_idFile, new('JcFileOutputStream', [fld(this, f_fileName)])),
                local(l_idOutData, new('JcDataOutputStream', [l_idFile])),
                do(send(l_idOutData, jm_writeBytes, [l_text])),
                ret(true)], []),
            ret(false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "deleteAtStart", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcSmallDelete', i, jm_deleteBetween, [l_start, l_end, l_newText],
    [nop,
        try([
            local(l_beginIndex, 0),
            local(l_endIndex, 0),
            set(l_beginIndex, send(fld(this, f_string), jm_indexOf, [l_start])),
            set(l_endIndex, send(fld(this, f_string), jm_indexOf, [l_end])),
            if(and(and(and(and(cmp(gt, l_endIndex, l_beginIndex), cmp(ge, l_beginIndex, 0)), cmp(ge, l_endIndex, 0)), cmp(lt, l_beginIndex, 50)), cmp(lt, l_endIndex, 425)), [
                local(l_newStart, send(fld(this, f_string), jm_substring, [0, l_beginIndex])),
                local(l_text, send(fld(this, f_string), jm_substring, [bin(i, add, l_endIndex, send(l_end, jm_length, [])), send(fld(this, f_string), jm_length, [])])),
                local(l_idFile, new('JcFileOutputStream', [fld(this, f_fileName)])),
                local(l_idOutData, new('JcDataOutputStream', [l_idFile])),
                do(send(l_idOutData, jm_writeBytes, [cat(str(cat(str(l_newStart), str(l_newText))), str(l_text))])),
                ret(true)], []),
            ret(false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_IDLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "deleteAtStart", l_e]))], []),
            ret(false)])], none)]).

