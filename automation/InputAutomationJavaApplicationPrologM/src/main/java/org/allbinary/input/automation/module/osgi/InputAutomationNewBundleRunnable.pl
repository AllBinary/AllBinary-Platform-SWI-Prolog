% Generated Code Do Not Modify

jclass('JcInputAutomationNewBundleRunnable', 'JObject', ['JcRunnableInterface'], [f_logUtil = null, f_commonStrings = null, f_inputAutomationBundleActivator = null, f_running = false, f_fileBasicArrayList = null], ['FILE' = null, 'JAR_DIR_PROP' = null, 'INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH' = null, 'MODULES_START_LEVEL' = 0], 'org.allbinary.input.automation.module.osgi', class).

jmethod('JcInputAutomationNewBundleRunnable', s, jclinit, [],
    [nop,
        set(sf('JcInputAutomationNewBundleRunnable', 'FILE'), "file:"),
        set(sf('JcInputAutomationNewBundleRunnable', 'JAR_DIR_PROP'), "org.knopflerfish.gosg.jars"),
        set(sf('JcInputAutomationNewBundleRunnable', 'INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH'), "ia/auto"),
        set(sf('JcInputAutomationNewBundleRunnable', 'MODULES_START_LEVEL'), 8)]).

    
jmethod('JcInputAutomationNewBundleRunnable', s, jnew, [l_inputAutomationBundleActivator],
    [ret(alloc('JcInputAutomationNewBundleRunnable', jinit_JcInputAutomationNewBundleRunnable, [l_inputAutomationBundleActivator], false))]).

jmethod('JcInputAutomationNewBundleRunnable', i, jinit_JcInputAutomationNewBundleRunnable, [l_inputAutomationBundleActivator],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_inputAutomationBundleActivator), l_inputAutomationBundleActivator),
        set(fld(this, f_fileBasicArrayList), new('JcBasicArrayListD', []))]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_setThread, [l_thread],
    [nop]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_updateModules, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "updateModules"])),
        local(l_list, send(this, jm_findNewModules, [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_bundle, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_bundle, send(this, jm_install, [send(l_list, jm_get, [l_index])])),
            if(ne(l_bundle, null), [
                do(send(l_bundle, jm_start, [sf('JcInputAutomationNewBundleRunnable', 'MODULES_START_LEVEL')]))], [])])]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_getAllJarSymbolicNameHashMap, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getAllJarSymbolicNameHashMap"])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_jarFileBasicArrayList, send(this, jm_getJarModuleFileBasicArrayList, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Jar Module Files: "), str(l_jarFileBasicArrayList)), this, "getAllJarSymbolicNameHashMap"])),
        local(l_size, send(l_jarFileBasicArrayList, jm_size, [])),
        local(l_file, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_file, send(l_jarFileBasicArrayList, jm_get, [l_index])),
            if(not(send(l_file, jm_isDirectory, [])), [
                local(l_fileInputStream, new('JcFileInputStream', [l_file])),
                local(l_jarInputStream, new('JcJarInputStream', [l_fileInputStream])),
                local(l_manifest, send(l_jarInputStream, jm_getManifest, [])),
                if(eq(l_manifest, null), [], [
                    local(l_symbolicName, send(send(l_manifest, jm_getMainAttributes, []), jm_getValue, [sf('JcConstants', 'BUNDLE_SYMBOLICNAME')])),
                    if(ne(l_symbolicName, null), [
                        do(send(l_hashMap, jm_put, [l_symbolicName, new('JcURL', [cat(str(sf('JcInputAutomationNewBundleRunnable', 'FILE')), str(send(l_file, jm_getAbsolutePath, [])))])]))], [])])], [])]),
        ret(l_hashMap)]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_getJarModuleFileBasicArrayList, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getJarModuleFileBasicArrayList"])),
        local(l_baseJarPath, scall('JcSystem', jm_getProperty, [sf('JcInputAutomationNewBundleRunnable', 'JAR_DIR_PROP')])),
        if(send(l_baseJarPath, jm_startsWith, [sf('JcInputAutomationNewBundleRunnable', 'FILE')]), [
            set(l_baseJarPath, send(l_baseJarPath, jm_substring, [send(sf('JcInputAutomationNewBundleRunnable', 'FILE'), jm_length, [])]))], []),
        local(l_jarFileFilter, scall('JcBasicFileFilterUtil', jm_getInstance, [".jar"])),
        local(l_path, cat(str(l_baseJarPath), str(sf('JcInputAutomationNewBundleRunnable', 'INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH')))),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Path: "), str(l_path)), this, "getJarModuleFileBasicArrayList"])),
        local(l_file, new('JcFile', [l_path])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("File: "), str(send(l_file, jm_getAbsolutePath, [])))), str(" isDirectory: "))), str(send(l_file, jm_isDirectory, []))), this, "getJarModuleFileBasicArrayList"])),
        ret(send(scall('JcSubDirectory', jm_getInstance, []), jm_search, [l_jarFileFilter, scall('JcFileWrapperUtil', jm_wrapFile, [l_file])]))]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_getInstalledJarSymbolicNameBasicArrayList, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getInstalledJarSymbolicNameBasicArrayList"])),
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_bundleContext, scall('JcInputAutomationBundleActivator', jm_getBundleContext, [])),
        local(l_bundleArray, send(l_bundleContext, jm_getBundles, [])),
        if(ne(l_bundleArray, null), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("bundleArray: "), str(alen(l_bundleArray))), this, "getInputAutomationModuleServices"])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_bundleArray)), [do(pre(l_index, i, 1))], [
                local(l_bundle, idx(l_bundleArray, l_index)),
                do(send(l_vector, jm_add, [send(l_bundle, jm_getSymbolicName, [])]))])], []),
        ret(l_vector)]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_isInstalled, [l_symbolicName],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(l_symbolicName)), this, "isInstalled"])),
        local(l_list, send(this, jm_getInstalledJarSymbolicNameBasicArrayList, [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_nextSymbolicName, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextSymbolicName, send(l_list, jm_get, [l_index])),
            if(eq(send(l_nextSymbolicName, jm_compareTo, [l_symbolicName]), 0), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_findNewModules, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "findNewModules"])),
        local(l_vector, new('JcBasicArrayListD', [])),
        local(l_hashMap, send(this, jm_getAllJarSymbolicNameHashMap, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("All: "), str(l_hashMap)), this, "findNewModules"])),
        local(l_set, send(l_hashMap, jm_keySet, [])),
        local(l_symbolicNameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_symbolicNameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_symbolicName, idx(l_symbolicNameArray, l_index)),
            if(not(send(this, jm_isInstalled, [l_symbolicName])), [
                do(send(l_vector, jm_add, [send(l_hashMap, jm_get, [l_symbolicName])]))], [])]),
        ret(l_vector)]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_install, [l_url],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START)), str(l_url)), this, "install"])),
        local(l_bundleContext, scall('JcInputAutomationBundleActivator', jm_getBundleContext, [])),
        ret(send(l_bundleContext, jm_installBundle, [send(l_url, jm_toString, [])]))]).

    
jmethod('JcInputAutomationNewBundleRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            while(send(this, jm_isRunning, []), [
                do(send(l_timeHelper, jm_setStartTimeTNT, [])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings), f_RUN)])),
                do(send(this, jm_updateModules, [])),
                break]),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

