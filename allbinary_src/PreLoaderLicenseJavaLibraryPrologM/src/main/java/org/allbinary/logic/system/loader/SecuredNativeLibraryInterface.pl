% Generated Code Do Not Modify

jclass('JcSecuredNativeLibraryInterface', 'JObject', [], [], [], 'org.allbinary.logic.system.loader', interface).

jmethod('JcSecuredNativeLibraryInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcSecuredNativeLibraryInterface', i, jm_load, [],
    [abstract('JcSecuredNativeLibraryInterface.load')]).

    
jmethod('JcSecuredNativeLibraryInterface', i, jm_unload, [],
    [abstract('JcSecuredNativeLibraryInterface.unload')]).

    
jmethod('JcSecuredNativeLibraryInterface', i, jm_unlock, [l_key],
    [abstract('JcSecuredNativeLibraryInterface.unlock')]).

    
jmethod('JcSecuredNativeLibraryInterface', i, jm_getLibraryName, [],
    [abstract('JcSecuredNativeLibraryInterface.getLibraryName')]).

    
jmethod('JcSecuredNativeLibraryInterface', i, jm_getName, [],
    [abstract('JcSecuredNativeLibraryInterface.getName')]).

