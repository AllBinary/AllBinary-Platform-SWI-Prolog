% Generated Code Do Not Modify

jclass('JcWorkFlowsTag', 'JcStoreValidationTransformTag', [], [], [], 'tags.admin', class).

jmethod('JcWorkFlowsTag', s, jclinit, [],
    [nop,
        do(scall('JcStoreValidationTransformTag', jclinit, []))]).

    
jmethod('JcWorkFlowsTag', s, jnew, [],
    [ret(alloc('JcWorkFlowsTag', jinit_JcWorkFlowsTag, [], false))]).

jmethod('JcWorkFlowsTag', i, jinit_JcWorkFlowsTag, [],
    [nop,
        do(nv(this, 'JcStoreValidationTransformTag', jinit_JcStoreValidationTransformTag, []))]).

    
jmethod('JcWorkFlowsTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(ne(send(this, jm_getCommand, []), null), [
                if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'NEW')]), 0), [
                    do(send(this, jm_setName, ["New WorkFlow View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.workflow.NewView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_INSERT)]), 0), [
                    do(send(this, jm_setName, ["Add Validation WorkFlow View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.workflow.AddValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'VIEW')]), 0), [
                    do(send(this, jm_setName, ["Validation WorkFlow View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.workflow.WorkflowsValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'EDIT')]), 0), [
                    do(send(this, jm_setName, ["Validation WorkFlow View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.workflow.EditValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_UPDATE)]), 0), [
                    do(send(this, jm_setName, ["Update Validation WorkFlow View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.workflow.UpdateValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DELETE)]), 0), [
                    do(send(this, jm_setName, ["Delete Validation WorkFlow View"])),
                    do(send(this, jm_setObjectFile, ["views.admin.workflow.DeleteValidationView"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'BACKUP')]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [sf('JcGLOBALS2', 'RESTORE')]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_DROP)]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    if(eq(send(send(this, jm_getCommand, []), jm_compareTo, [fld(fld(this, f_commonStrings), f_CREATE)]), 0), [
                    throw(new('JcException', ["View not implemented"]))], [
                    throw(new('JcException', [cat(str("No Such View Command: "), str(send(this, jm_getCommand, [])))]))])])])])])])])])])]),
                ret(sup(this, 'JcStoreValidationTransformTag', jm_doStartTag, []))], []),
            throw(new('JcException', ["Command Null"]))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcStoreValidationTransformTag', 'SKIP_BODY'))])], none)]).

