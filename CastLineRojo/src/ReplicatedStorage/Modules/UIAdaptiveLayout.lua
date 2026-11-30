local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local UIAdaptiveLayout = {}

local function fitAxis(scale: number, length: number, anchor: number, fraction: number, available: number): number
	if anchor < 0 or anchor > available then
		return 0
	end
	if fraction > 0 then
		scale = math.min(scale, anchor / (length * fraction))
	end
	if fraction < 1 then
		scale = math.min(scale, (available - anchor) / (length * (1 - fraction)))
	end
	return scale
end

-- All positions and dimensions use the ScreenGui's safe-area coordinate space, except viewportSize.
function UIAdaptiveLayout.ComputeScale(
	baseSize: Vector2,
	anchorPosition: Vector2,
	anchorPoint: Vector2,
	safeSize: Vector2,
	viewportSize: Vector2,
	touchOnly: boolean
): number?
	if baseSize.X <= 0 or baseSize.Y <= 0 or safeSize.X <= 0 or safeSize.Y <= 0
		or viewportSize.X <= 0 or viewportSize.Y <= 0
	then
		return nil
	end

	local deviceScale = if not touchOnly then 1 elseif math.min(viewportSize.X, viewportSize.Y) < 500 then 1.2 else 1.1
	local scale = math.min(deviceScale, safeSize.X * 0.95 / baseSize.X)
	scale = fitAxis(scale, baseSize.X, anchorPosition.X, anchorPoint.X, safeSize.X)
	return fitAxis(scale, baseSize.Y, anchorPosition.Y, anchorPoint.Y, safeSize.Y)
end

-- Bind once to a direct ScreenGui child with authored sizing, before animating its position.
function UIAdaptiveLayout.BindFrame(screenGui: ScreenGui, frame: GuiObject, uiScale: UIScale): () -> ()
	local size = frame.Size
	local constraint = frame.SizeConstraint
	local restingPosition = frame.Position
	local anchorPoint = frame.AnchorPoint
	local active = true
	local cameraConnection: RBXScriptConnection?

	local function refresh()
		local camera = Workspace.CurrentCamera
		if not active or not camera then
			return
		end

		local safeSize = screenGui.AbsoluteSize
		local widthBasis = if constraint == Enum.SizeConstraint.RelativeYY then safeSize.Y else safeSize.X
		local heightBasis = if constraint == Enum.SizeConstraint.RelativeXX then safeSize.X else safeSize.Y
		local baseSize = Vector2.new(size.X.Scale * widthBasis + size.X.Offset, size.Y.Scale * heightBasis + size.Y.Offset)
		local anchorPosition = Vector2.new(
			restingPosition.X.Scale * safeSize.X + restingPosition.X.Offset,
			restingPosition.Y.Scale * safeSize.Y + restingPosition.Y.Offset
		)
		local touchOnly = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
		local scale = UIAdaptiveLayout.ComputeScale(baseSize, anchorPosition, anchorPoint, safeSize, camera.ViewportSize, touchOnly)
		if scale ~= nil then
			uiScale.Scale = scale
		end
	end

	local function observeCamera()
		if not active then
			return
		end
		if cameraConnection then
			cameraConnection:Disconnect()
			cameraConnection = nil
		end
		local camera = Workspace.CurrentCamera
		if camera then
			cameraConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
		end
		refresh()
	end

	local connections = {
		screenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh),
		UserInputService:GetPropertyChangedSignal("TouchEnabled"):Connect(refresh),
		UserInputService:GetPropertyChangedSignal("MouseEnabled"):Connect(refresh),
		Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(observeCamera),
	}
	frame.Destroying:Once(function()
		active = false
		for _, connection in connections do
			connection:Disconnect()
		end
		if cameraConnection then
			cameraConnection:Disconnect()
			cameraConnection = nil
		end
	end)
	observeCamera()
	return refresh
end

return UIAdaptiveLayout
