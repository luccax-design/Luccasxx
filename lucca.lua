-- LUCCA SCRIPTS | FULL VERSION | MOBILE

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local setClip = setclipboard or toclipboard or function() end

local LP = Players.LocalPlayer
local KEY_TEXT = "luccascript00"
local DISCORD_LINK = "https://discord.gg/V7UbnsQEkB"

-- ===== STATES =====
local speedOn, jumpOn, noclipOn = false,false,false
local speedVal, jumpVal = 16,50
local hum,char

-- ===== CHARACTER =====
local function apply()
	if hum then
		hum.UseJumpPower = true
		hum.WalkSpeed = speedOn and speedVal or 16
		hum.JumpPower = jumpOn and jumpVal or 50
	end
end

local function onChar(c)
	char=c
	hum=c:WaitForChild("Humanoid")
	apply()
end

LP.CharacterAdded:Connect(onChar)
if LP.Character then onChar(LP.Character) end

RunService.Stepped:Connect(function()
	if noclipOn and char then
		for _,v in ipairs(char:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide=false
			end
		end
	end
end)

-- ===== GUI =====
local gui=Instance.new("ScreenGui",LP.PlayerGui)
gui.IgnoreGuiInset=true
gui.ResetOnSpawn=false

-- ===== 🤡 BUTTON =====
local clown=Instance.new("TextButton",gui)
clown.Size=UDim2.fromOffset(60,60)
clown.Position=UDim2.fromOffset(30,200)
clown.Text="🤡"
clown.TextScaled=true
clown.BackgroundColor3=Color3.fromRGB(35,35,35)
Instance.new("UICorner",clown).CornerRadius=UDim.new(1,0)

-- drag
do
	local drag,startPos,startInput
	clown.InputBegan:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
			drag=true
			startInput=i.Position
			startPos=clown.Position
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if drag and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement) then
			local d=i.Position-startInput
			clown.Position=UDim2.fromOffset(startPos.X.Offset+d.X,startPos.Y.Offset+d.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
			drag=false
		end
	end)
end

-- ===== PANEL =====
local panel=Instance.new("Frame",gui)
panel.Size=UDim2.fromOffset(520,260)
panel.AnchorPoint=Vector2.new(.5,.5)
panel.Position=UDim2.fromScale(.5,.5)
panel.BackgroundColor3=Color3.fromRGB(24,24,24)
panel.Visible=false
Instance.new("UICorner",panel).CornerRadius=UDim.new(0,14)

clown.MouseButton1Click:Connect(function()
	panel.Visible=not panel.Visible
end)

-- ===== SHAKE =====
local function shake()
	local o=panel.Position
	for i=1,6 do
		TweenService:Create(panel,TweenInfo.new(.05),{Position=o+UDim2.fromOffset(10,0)}):Play()
		task.wait(.05)
		TweenService:Create(panel,TweenInfo.new(.05),{Position=o-UDim2.fromOffset(10,0)}):Play()
		task.wait(.05)
	end
	panel.Position=o
end

-- ===== TITLE =====
local title=Instance.new("TextLabel",panel)
title.Size=UDim2.new(1,0,0,50)
title.BackgroundColor3=Color3.fromRGB(160,0,0)
title.Text="LUCCA SCRIPTS"
title.TextColor3=Color3.new(1,1,1)
title.Font=Enum.Font.GothamBold
title.TextSize=20

-- ===== KEY =====
local keyWrap=Instance.new("Frame",panel)
keyWrap.Size=UDim2.new(1,0,1,0)
keyWrap.BackgroundTransparency=1

local keyLabel=Instance.new("TextLabel",keyWrap)
keyLabel.Text="KEY"
keyLabel.Position=UDim2.fromScale(.5,.42)
keyLabel.AnchorPoint=Vector2.new(.5,1)
keyLabel.Size=UDim2.fromOffset(200,30)
keyLabel.BackgroundTransparency=1
keyLabel.TextColor3=Color3.new(1,1,1)
keyLabel.Font=Enum.Font.GothamBold

local keyBox=Instance.new("TextBox",keyWrap)
keyBox.Size=UDim2.fromOffset(260,36)
keyBox.Position=UDim2.fromScale(.5,.5)
keyBox.AnchorPoint=Vector2.new(.5,.5)
keyBox.PlaceholderText="Digite a key"
keyBox.BackgroundColor3=Color3.fromRGB(40,40,40)
keyBox.TextColor3=Color3.new(1,1,1)
Instance.new("UICorner",keyBox).CornerRadius=UDim.new(0,10)

-- ===== MAIN =====
local main=Instance.new("Frame",panel)
main.Size=UDim2.new(1,0,1,0)
main.BackgroundTransparency=1
main.Visible=false

keyBox.FocusLost:Connect(function()
	if keyBox.Text==KEY_TEXT then
		keyWrap.Visible=false
		main.Visible=true
	else
		keyBox.Text=""
		shake()
	end
end)

-- ===== TABS =====
local tabs=Instance.new("Frame",main)
tabs.Size=UDim2.new(1,0,0,52)
tabs.Position=UDim2.fromOffset(0,56)
tabs.BackgroundTransparency=1

local TAB_W,GAP=90,8
local total=(TAB_W*5)+(GAP*4)
local start=(520-total)/2

local function mkTab(txt,x)
	local b=Instance.new("TextButton",tabs)
	b.Size=UDim2.fromOffset(TAB_W,28)
	b.Position=UDim2.fromOffset(x,12)
	b.Text=txt
	b.BackgroundColor3=Color3.fromRGB(60,60,60)
	b.TextColor3=Color3.fromRGB(230,230,230)
	b.Font=Enum.Font.GothamBold
	b.TextSize=12
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,10)
	return b
end

local tInfo =mkTab("Info", start)
local tSpeed=mkTab("Speed",start+(TAB_W+GAP))
local tJump =mkTab("Jump", start+(TAB_W+GAP)*2)
local tNoc  =mkTab("Noclip",start+(TAB_W+GAP)*3)
local tFly  =mkTab("Fly",  start+(TAB_W+GAP)*4)

-- ===== PAGES =====
local function page()
	local f=Instance.new("Frame",main)
	f.Size=UDim2.new(1,0,1,-120)
	f.Position=UDim2.fromOffset(0,110)
	f.BackgroundTransparency=1
	f.Visible=false
	return f
end

local pInfo,pSpeed,pJump,pNoc,pFly=page(),page(),page(),page(),page()

local function show(p)
	for _,v in ipairs({pInfo,pSpeed,pJump,pNoc,pFly}) do
		v.Visible=false
	end
	p.Visible=true
end

tInfo.MouseButton1Click:Connect(function() show(pInfo) end)
tSpeed.MouseButton1Click:Connect(function() show(pSpeed) end)
tJump.MouseButton1Click:Connect(function() show(pJump) end)
tNoc.MouseButton1Click:Connect(function() show(pNoc) end)
tFly.MouseButton1Click:Connect(function() show(pFly) end)

-- ===== INFO =====
local infoText=Instance.new("TextLabel",pInfo)
infoText.Size=UDim2.new(1,-40,0,80)
infoText.Position=UDim2.fromOffset(20,10)
infoText.BackgroundTransparency=1
infoText.TextWrapped=true
infoText.TextColor3=Color3.new(1,1,1)
infoText.Font=Enum.Font.Gotham
infoText.TextSize=14
infoText.Text="Para usar a versão v2 do script,\nentre no nosso Discord oficial."

local discordBtn=Instance.new("TextButton",pInfo)
discordBtn.Size=UDim2.fromOffset(360,40)
discordBtn.Position=UDim2.fromScale(.5,.65)
discordBtn.AnchorPoint=Vector2.new(.5,.5)
discordBtn.BackgroundColor3=Color3.fromRGB(160,0,0)
discordBtn.Text=DISCORD_LINK
discordBtn.TextColor3=Color3.new(1,1,1)
discordBtn.Font=Enum.Font.GothamBold
discordBtn.TextSize=14
Instance.new("UICorner",discordBtn).CornerRadius=UDim.new(0,12)

local copied=Instance.new("TextLabel",pInfo)
copied.Size=UDim2.fromOffset(300,30)
copied.Position=UDim2.fromScale(.5,.82)
copied.AnchorPoint=Vector2.new(.5,.5)
copied.BackgroundTransparency=1
copied.Text="Você copiou o link!"
copied.TextColor3=Color3.new(1,1,1)
copied.Font=Enum.Font.GothamBold
copied.TextSize=14
copied.TextTransparency=1
copied.Visible=false

discordBtn.MouseButton1Click:Connect(function()
	setClip(DISCORD_LINK)
	copied.Visible=true
	copied.TextTransparency=0
	task.delay(3,function()
		TweenService:Create(copied,TweenInfo.new(.4),{TextTransparency=1}):Play()
	end)
end)

-- ===== SPEED / JUMP / NOCLIP / FLY CONTENT =====
local function slider(parent,labelText,get,set)
	local label=Instance.new("TextLabel",parent)
	label.Position=UDim2.fromOffset(30,10)
	label.Size=UDim2.fromOffset(200,30)
	label.BackgroundTransparency=1
	label.TextColor3=Color3.new(1,1,1)
	label.Font=Enum.Font.GothamBold
	label.TextSize=14

	local bar=Instance.new("Frame",parent)
	bar.Position=UDim2.fromOffset(30,50)
	bar.Size=UDim2.fromOffset(360,10)
	bar.BackgroundColor3=Color3.fromRGB(60,60,60)
	Instance.new("UICorner",bar).CornerRadius=UDim.new(1,0)

	local fill=Instance.new("Frame",bar)
	fill.BackgroundColor3=Color3.fromRGB(0,120,255)
	Instance.new("UICorner",fill).CornerRadius=UDim.new(1,0)

	local function update(v)
		label.Text=labelText..": "..v
		fill.Size=UDim2.fromScale(v/200,1)
	end
	update(get())

	bar.InputBegan:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
			local x=math.clamp((i.Position.X-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
			set(math.floor(x*200))
			update(get())
			apply()
		end
	end)
end

slider(pSpeed,"Velocidade",function() return speedVal end,function(v) speedVal=v end)
slider(pJump,"Pulo",function() return jumpVal end,function(v) jumpVal=v end)

local function toggleBtn(parent,text,callback,y)
	local b=Instance.new("TextButton",parent)
	b.Position=UDim2.fromOffset(30,y)
	b.Size=UDim2.fromOffset(160,36)
	b.BackgroundColor3=Color3.fromRGB(160,0,0)
	b.Text=text
	b.TextColor3=Color3.new(1,1,1)
	b.Font=Enum.Font.GothamBold
	b.TextSize=14
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,12)
	b.MouseButton1Click:Connect(callback)
	return b
end

toggleBtn(pSpeed,"Ativar Speed",function()
	speedOn=not speedOn
	apply()
end,90)

toggleBtn(pJump,"Ativar Jump",function()
	jumpOn=not jumpOn
	apply()
end,90)

toggleBtn(pNoc,"Ativar Noclip",function()
	noclipOn=not noclipOn
end,20)

toggleBtn(pFly,"Ativar Fly",function()
	loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fly-gui-v3-30439"))()
end,20)

-- DEFAULT
show(pInfo)
