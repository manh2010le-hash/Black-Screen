local p=game:GetService("Players").LocalPlayer
local on=false
local g=Instance.new("ScreenGui",p.PlayerGui)
g.IgnoreGuiInset=true g.ResetOnSpawn=false

local b=Instance.new("ImageButton",g)
b.Size=UDim2.new(0,60,0,60)
b.Position=UDim2.new(0.9,-30,0.8,-30)
b.Image="rbxassetid://11818627075"
b.BackgroundTransparency=1
b.Active=true b.Draggable=true
b.ZIndex=2

b.MouseButton1Click:Connect(function()
	on=not on
	local f=g:FindFirstChild("B")
	if on and not f then
		f=Instance.new("Frame",g)
		f.Name="B"
		f.Size=UDim2.new(1,0,1,0)
		f.BackgroundColor3=Color3.new(0,0,0)
		f.BorderSizePixel=0
		f.ZIndex=1
	elseif not on and f then
		f:Destroy()
	end
end)
