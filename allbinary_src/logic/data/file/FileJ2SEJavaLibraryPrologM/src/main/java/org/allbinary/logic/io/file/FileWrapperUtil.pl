% Generated Code Do Not Modify

jclass('JcFileWrapperUtil', 'JObject', [], [], [], 'org.allbinary.logic.io.file', class).

jmethod('JcFileWrapperUtil', s, jclinit, [],
    [nop]).

jmethod('JcFileWrapperUtil', s, jnew, [],
    [ret(alloc('JcFileWrapperUtil', jinit_JcFileWrapperUtil, [], false))]).

jmethod('JcFileWrapperUtil', i, jinit_JcFileWrapperUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFileWrapperUtil', s, jm_wrapFiles, [l_files],
    [nop,
        try([
            local(l_abFileArray, newarr([alen(l_files)], null)),
            for([local(l_index, bin(i, sub, alen(l_files), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                set(idx(l_abFileArray, l_index), new('JcAbFile', [idx(l_files, l_index)]))]),
            ret(l_abFileArray)], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putSE, ["Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", l_e])),
            ret(newarr([0], null))])], none)]).

    
jmethod('JcFileWrapperUtil', s, jm_wrapFile, [l_file],
    [nop,
        try([
            ret(new('JcAbFile', [l_file]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putSE, ["Exception Wrapping File", "FileWrapperUtil", "wrapFile", l_e])),
            ret(sf('JcAbFile', 'NULL_FILE'))])], none)]).

