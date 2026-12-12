% Generated Code Do Not Modify

jclass('JcExitCloseListener', 'JObject', ['JcCloseJDialogListenerInterface'], [], [], 'org.allbinary.gui.dialog', class).

jmethod('JcExitCloseListener', s, jclinit, [],
    [nop]).

    
jmethod('JcExitCloseListener', s, jnew, [],
    [ret(alloc('JcExitCloseListener', jinit_JcExitCloseListener, [], false))]).

jmethod('JcExitCloseListener', i, jinit_JcExitCloseListener, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcExitCloseListener', i, jm_onClose, [],
    [nop,
        do(scall('JcSystem', jm_exit, [neg(i, 1)]))]).

