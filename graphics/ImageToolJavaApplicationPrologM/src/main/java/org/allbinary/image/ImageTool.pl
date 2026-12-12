% Generated Code Do Not Modify

jclass('JcImageTool', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.image', class).

jmethod('JcImageTool', s, jclinit, [],
    [nop]).

    
jmethod('JcImageTool', s, jnew, [],
    [ret(alloc('JcImageTool', jinit_JcImageTool, [], false))]).

jmethod('JcImageTool', i, jinit_JcImageTool, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcImageTool', s, jm_main, [l_args],
    [nop,
        do(scall('JcEventQueue', jm_invokeLater, [anon(1, 'JcAnon_org_allbinary_image_ImageTool_1', 'JcARunnable', [], [m(jm_run, [], [nop,
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                try([
                    do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), ja(1), fld(l_commonStrings, f_RUN)])),
                    do(send(new('JcImageToolJFrame', []), jm_setVisible, [true]))], [c(['JcException'], l_e, [
                    do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), ja(1), fld(l_commonStrings, f_RUN), l_e]))])], none)])], [])]))]).

jclass('JcAnon_org_allbinary_image_ImageTool_1', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.image', anonymous).

