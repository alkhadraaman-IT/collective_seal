enum DuaTrigger { personal, group }

typedef DuaCycle = ({String uid, String khatmaId, int cycle});

typedef DuaPrompt = ({DuaCycle key, Set<DuaTrigger> triggers});
