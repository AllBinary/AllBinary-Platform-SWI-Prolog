% Generated Code Do Not Modify

jclass('JcThrustAIVisitorFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.ag.ai', class).

jmethod('JcThrustAIVisitorFactory', s, jclinit, [],
    [nop,
        set(sf('JcThrustAIVisitorFactory', 'instance'), new('JcThrustAIVisitor', []))]).

jmethod('JcThrustAIVisitorFactory', s, jnew, [],
    [ret(alloc('JcThrustAIVisitorFactory', jinit_JcThrustAIVisitorFactory, [], false))]).

jmethod('JcThrustAIVisitorFactory', i, jinit_JcThrustAIVisitorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcThrustAIVisitorFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThrustAIVisitorFactory', 'instance'))]).

