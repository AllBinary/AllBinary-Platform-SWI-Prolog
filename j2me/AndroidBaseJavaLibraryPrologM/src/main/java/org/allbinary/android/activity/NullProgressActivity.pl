% Generated Code Do Not Modify

jclass('JcNullProgressActivity', 'JObject', ['JcProgressActivityInterface'], [], ['NULL_PROGRESS_ACTIVITY' = null], 'org.allbinary.android.activity', class).

jmethod('JcNullProgressActivity', s, jclinit, [],
    [nop,
        set(sf('JcNullProgressActivity', 'NULL_PROGRESS_ACTIVITY'), new('JcNullProgressActivity', []))]).

jmethod('JcNullProgressActivity', s, jnew, [],
    [ret(alloc('JcNullProgressActivity', jinit_JcNullProgressActivity, [], false))]).

jmethod('JcNullProgressActivity', i, jinit_JcNullProgressActivity, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullProgressActivity', i, jm_runOnUiThread, [l_action],
    [nop]).

    
jmethod('JcNullProgressActivity', i, jm_onDismissTitleProgressBar, [],
    [nop]).

    
jmethod('JcNullProgressActivity', i, jm_onShowTitleProgressBar, [l_value, l_indeterminate],
    [nop]).

    
jmethod('JcNullProgressActivity', i, jm_onTitleProgressBarSetProgress, [l_value],
    [nop]).

