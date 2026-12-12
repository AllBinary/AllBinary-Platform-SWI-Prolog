% Generated Code Do Not Modify

jclass('JcNativeLibraryHelperWrapper', 'JObject', [], [f_libraryName = null, f_loader = null, f_anyType = null], [], 'org.allbinary.logic.system.loader', class).

jmethod('JcNativeLibraryHelperWrapper', s, jclinit, [],
    [nop]).

    
jmethod('JcNativeLibraryHelperWrapper', s, jnew, [l_libraryName],
    [ret(alloc('JcNativeLibraryHelperWrapper', jinit_JcNativeLibraryHelperWrapper, [l_libraryName], false))]).

jmethod('JcNativeLibraryHelperWrapper', i, jinit_JcNativeLibraryHelperWrapper, [l_libraryName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_setLibraryName, [l_libraryName]))]).

    
jmethod('JcNativeLibraryHelperWrapper', i, jm_load, [],
    [nop,
        local(l_params, newarr([1], null)),
        set(idx(l_params, 0), send(this, jm_getLibraryName, [])),
        local(l_classes, newarr([1], null)),
        set(idx(l_classes, 0), send(send(this, jm_getLibraryName, []), jm_getClass, [])),
        set(fld(this, f_loader), new('JcNativeLibraryClassLoader', [send(send(this, jm_getClass, []), jm_getClassLoader, [])])),
        local(l_myClass, send(fld(this, f_loader), jm_loadClass, ["dynamic.NativeLibraryHelper"])),
        local(l_constructor, send(l_myClass, jm_getConstructor, [l_classes])),
        set(fld(this, f_anyType), send(l_constructor, jm_newInstance, [l_params])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_method, send(send(fld(this, f_anyType), jm_getClass, []), jm_getMethod, [fld(l_commonStrings, f_LOAD), null])),
        do(send(l_method, jm_invoke, [fld(this, f_anyType), null]))]).

    
jmethod('JcNativeLibraryHelperWrapper', i, jm_unload, [],
    [nop,
        set(fld(this, f_anyType), null),
        set(fld(this, f_loader), null),
        do(scall('JcSystem', jm_gc, [])),
        do(scall('JcSystem', jm_gc, []))]).

    
jmethod('JcNativeLibraryHelperWrapper', i, jm_toString, [],
    [nop,
        ret(cat(str("Library: "), str(send(this, jm_getLibraryName, []))))]).

    
jmethod('JcNativeLibraryHelperWrapper', i, jm_getLibraryName, [],
    [nop,
        ret(fld(this, f_libraryName))]).

    
jmethod('JcNativeLibraryHelperWrapper', i, jm_setLibraryName, [l_libraryName],
    [nop,
        set(fld(this, f_libraryName), l_libraryName)]).

