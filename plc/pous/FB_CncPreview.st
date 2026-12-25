FUNCTION_BLOCK FB_CncPreview
VAR_INPUT
    xStep : BOOL;
    xReset : BOOL;
    uiBlockCount : UINT;
END_VAR
VAR_OUTPUT
    uiCompleted : UINT;
    xDone : BOOL;
END_VAR
VAR
    xPreviousStep : BOOL;
END_VAR

(* Yalnızca blok sayar. NC dosyası okumaz ve eksen komutu üretmez. *)
IF xReset OR (uiBlockCount = 0) THEN
    uiCompleted := 0;
ELSIF uiCompleted > uiBlockCount THEN
    uiCompleted := uiBlockCount;
ELSIF xStep AND NOT xPreviousStep AND (uiCompleted < uiBlockCount) THEN
    uiCompleted := uiCompleted + 1;
END_IF;

(* Sıfırlama sırasında basılı kalan düğme yeni bir adım sayılmaz. *)
xPreviousStep := xStep;
xDone := (uiBlockCount > 0) AND (uiCompleted = uiBlockCount);
END_FUNCTION_BLOCK
