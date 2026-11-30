local SeahorsePose = {}

-- These four templates already have +Y as up and -Z as forward.
local uprightSwimmers = {
	GreenSeahorse = true,
	ZebraSeahorse = true,
	EmberSeahorse = true,
	BrambleSeahorse = true,
}

function SeahorsePose.IsUprightSwimmer(modelName: string): boolean
	return uprightSwimmers[modelName] == true
end

return SeahorsePose
