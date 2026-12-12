% Generated Code Do Not Modify

jclass('JcJarUtil', 'JObject', [], [f_jarURL = null], [], 'org.allbinary.logic.java.jar', class).

jmethod('JcJarUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcJarUtil', s, jnew, [l_jarURL],
    [ret(alloc('JcJarUtil', jinit_JcJarUtil, [l_jarURL], false))]).

jmethod('JcJarUtil', i, jinit_JcJarUtil, [l_jarURL],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_jarURL), l_jarURL)]).

    
jmethod('JcJarUtil', i, jm_show, [],
    [nop,
        local(l_cache, newarr([1024], 0)),
        try([
            local(l_conn, send(fld(this, f_jarURL), jm_openConnection, [])),
            local(l_jis, new('JcJarInputStream', [send(l_conn, jm_getInputStream, [])])),
            while(true, [
                local(l_entry, send(l_jis, jm_getNextJarEntry, [])),
                if(ne(l_entry, null), [
                    if(not(send(l_entry, jm_isDirectory, [])), [
                        local(l_offset, 0),
                        local(l_i, 0),
                        while(ne(asg(l_i, send(l_jis, jm_read, [l_cache, l_offset, bin(i, sub, alen(l_cache), l_offset)])), neg(i, 1)), [
                            set(l_offset, bin(i, add, l_offset, l_i)),
                            if(cmp(ge, l_offset, alen(l_cache)), [
                                local(l_newcache, newarr([bin(i, add, alen(l_cache), 1024)], 0)),
                                do(rt(arraycopy, [l_cache, 0, l_newcache, 0, alen(l_cache)])),
                                set(l_cache, l_newcache)], [])]),
                        local(l_tmp, newarr([l_offset], 0)),
                        do(rt(arraycopy, [l_cache, 0, l_tmp, 0, l_offset])),
                        do(rt(println, [str(send(l_entry, jm_getName, []))]))], [])], [
                    break])])], [c(['JcIOException'], l_ex, [
            do(rt(println, [str(l_ex)])),
            do(send(l_ex, jm_printStackTrace, []))])], none)]).

    
jmethod('JcJarUtil', s, jm_main, [l_args],
    [nop,
        do(send(new('JcJarUtil', [new('JcURL', ["file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar"])]), jm_show, []))]).

