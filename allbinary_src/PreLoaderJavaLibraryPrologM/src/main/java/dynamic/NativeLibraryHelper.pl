% Generated Code Do Not Modify

jclass('JcNativeLibraryHelper', 'JObject', [], [f_library = null], [], 'dynamic', class).

jmethod('JcNativeLibraryHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcNativeLibraryHelper', s, jnew, [l_library],
    [ret(alloc('JcNativeLibraryHelper', jinit_JcNativeLibraryHelper, [l_library], false))]).

jmethod('JcNativeLibraryHelper', i, jinit_JcNativeLibraryHelper, [l_library],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_library), l_library)]).

    
jmethod('JcNativeLibraryHelper', i, jm_load, [],
    [nop,
        do(scall('JcSystem', jm_loadLibrary, [fld(this, f_library)]))]).

