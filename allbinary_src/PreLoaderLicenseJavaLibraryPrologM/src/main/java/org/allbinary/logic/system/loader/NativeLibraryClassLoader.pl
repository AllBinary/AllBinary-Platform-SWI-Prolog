% Generated Code Do Not Modify

jclass('JcNativeLibraryClassLoader', 'JcClassLoader', [], [f_message = null], [], 'org.allbinary.logic.system.loader', class).

jmethod('JcNativeLibraryClassLoader', s, jclinit, [],
    [nop,
        do(scall('JcClassLoader', jclinit, []))]).

    
jmethod('JcNativeLibraryClassLoader', s, jnew, [l_parent],
    [ret(alloc('JcNativeLibraryClassLoader', jinit_JcNativeLibraryClassLoader, [l_parent], false))]).

jmethod('JcNativeLibraryClassLoader', i, jinit_JcNativeLibraryClassLoader, [l_parent],
    [nop,
        do(nv(this, 'JcClassLoader', jinit_JcClassLoader, [l_parent])),
        set(fld(this, f_message), "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries")]).

