% Generated Code Do Not Modify

jclass('JcDeleteCloud', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.business.installer', class).

jmethod('JcDeleteCloud', s, jclinit, [],
    [nop]).

    
jmethod('JcDeleteCloud', s, jnew, [],
    [ret(alloc('JcDeleteCloud', jinit_JcDeleteCloud, [], false))]).

jmethod('JcDeleteCloud', i, jinit_JcDeleteCloud, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDeleteCloud', i, jm_delete, [l_prePath, l_current, l_total],
    [nop,
        try([
            if(send(scall('JcAbIOSystem', jm_getInstance, []), jm_isType, ["com.vobject.appengine.java.io"]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
                do(send(l_stringBuffer, jm_append, [l_prePath])),
                local(l_path, new('JcAbPath', [send(l_stringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
                local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_path])),
                local(l_fileBasicArrayList, send(scall('JcDirectory', jm_getInstance, []), jm_search, [l_file, true])),
                local(l_size, send(l_fileBasicArrayList, jm_size, [])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, ["Searched: "])),
                do(send(l_stringBuffer, jm_append, [send(l_path, jm_toFileSystemString, [])])),
                do(send(l_stringBuffer, jm_append, [" BasicArrayList: "])),
                do(send(l_stringBuffer, jm_appendint, [l_size])),
                local(l_portion, bin(i, add, bin(i, div, l_size, l_total), 1)),
                local(l_start, bin(i, mul, l_portion, l_current)),
                local(l_end, bin(i, add, l_start, l_portion)),
                if(cmp(gt, l_end, l_size), [
                    set(l_end, l_size)], []),
                do(send(l_stringBuffer, jm_append, [" Section: "])),
                do(send(l_stringBuffer, jm_appendint, [l_start])),
                do(send(l_stringBuffer, jm_append, [" - "])),
                do(send(l_stringBuffer, jm_appendint, [l_end])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "initialize()"])),
                local(l_nextFile, null),
                for([local(l_index, l_start)], cmp(lt, l_index, l_end), [do(pre(l_index, i, 1))], [
                    set(l_nextFile, send(l_fileBasicArrayList, jm_get, [l_index])),
                    try([
                        if(cmp(lt, send(send(l_nextFile, jm_getPath, []), jm_indexOf, [fld(scall('JcFileUploadData', jm_getInstance, []), f_FILE)]), 0), [
                            do(send(l_nextFile, jm_delete, []))], [])], [c(['JcException'], l_e, [])], none)]),
                do(send(fld(this, f_logUtil), jm_putF, ["Deleted Files From Cloud", this, "initialize()"]))], []),
            ret(true)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Unable to copy installer files into cloud", this, "initialize()", l_e])),
            ret(false)])], none)]).

