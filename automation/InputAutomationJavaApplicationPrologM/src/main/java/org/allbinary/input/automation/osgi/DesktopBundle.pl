% Generated Code Do Not Modify

jclass('JcDesktopBundle', 'JObject', [], [f_bundle = null], ['DESKTOP_SYMBOLIC_NAME' = null], 'org.allbinary.input.automation.osgi', class).

jmethod('JcDesktopBundle', s, jclinit, [],
    [nop,
        set(sf('JcDesktopBundle', 'DESKTOP_SYMBOLIC_NAME'), "org.knopflerfish.bundle.desktop")]).

    
jmethod('JcDesktopBundle', s, jnew, [],
    [ret(alloc('JcDesktopBundle', jinit_JcDesktopBundle, [], false))]).

jmethod('JcDesktopBundle', i, jinit_JcDesktopBundle, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_bundleContext, scall('JcInputAutomationBundleActivator', jm_getBundleContext, [])),
        if(ne(l_bundleContext, null), [
            local(l_bundleArray, send(l_bundleContext, jm_getBundles, [])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_bundleArray)), [do(pre(l_index, i, 1))], [
                local(l_bundle, idx(l_bundleArray, l_index)),
                local(l_symbolicName, send(l_bundle, jm_getSymbolicName, [])),
                if(eq(send(l_symbolicName, jm_compareTo, [sf('JcDesktopBundle', 'DESKTOP_SYMBOLIC_NAME')]), 0), [
                    set(fld(this, f_bundle), l_bundle)], [])])], [
            local(l_textJDialog, new('JcBasicTextJDialog', ["BundlContext is Null"])),
            do(send(l_textJDialog, jm_setVisible, [true]))])]).

    
jmethod('JcDesktopBundle', i, jm_start, [],
    [nop,
        do(send(fld(this, f_bundle), jm_start, []))]).

