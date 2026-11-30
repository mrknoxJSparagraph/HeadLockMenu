local T=__T local E=TestEnv local SC=T.SC
local function eq(a,b,label)assert(a==b,(label or"Mismatch")..": "..tostring(a).." ~= "..tostring(b))end
E.localPlayer.Character.Parent=E.killers E.owner.Character.Parent=E.survivors
E.other2.Character:FindFirstChild("HumanoidRootPart").Position=Vector3.new(50,700,0)
game.services.RunService.Heartbeat:Fire(0.5)
T.selectGame("SAKTK")
assert(not E.find(T.main,"  Juggernaut","TextButton"))
E.click(T.main,"  Kill")
local list=assert(T.content:FindFirstChild("KillPlayerList",true))
local button=assert(T.content:FindFirstChild("KillSelected",true))
assert(not list:FindFirstChild("KillPlayer_"..E.owner.UserId),"Owner should stay excluded")
list:FindFirstChild("KillPlayer_"..E.other.UserId).Activated:Fire()
button.Activated:Fire()eq(SC.juggernautAutoKill.enabled,true)
local frame=game.services.RunService.Steps.HeadLockMenuJuggernautAutoKill
frame()eq(SC.juggernautAutoKill.target,E.other,"Selected eligible player")
eq(button.Text,"Stop Kill")
E.other.Character:FindFirstChildOfClass("Humanoid").Health=0
frame()eq(SC.juggernautAutoKill.enabled,false,"Stops after selected player's death")
eq(button.Text,"Kill")eq(SC.killMenu.message,"Finished")
local root=E.localPlayer.Character:FindFirstChild("HumanoidRootPart")
eq(root.CFrame.LookVector.Y,0,"Upright after stopping")
eq(E.localPlayer.Character:FindFirstChildOfClass("Humanoid").AutoRotate,true)
eq(root.AssemblyAngularVelocity.Magnitude,0)eq(root.AssemblyLinearVelocity.Magnitude,0)
eq(E.owner.Character:FindFirstChildOfClass("Humanoid").Health,100,"Owner stays alive")

E.other.Character:FindFirstChildOfClass("Humanoid").Health=100
T.content:FindFirstChild("KillEveryone",true).Activated:Fire()
button.Activated:Fire()frame()eq(SC.juggernautAutoKill.target,E.other)
E.other.Character:FindFirstChildOfClass("Humanoid").Health=0
frame()eq(SC.juggernautAutoKill.enabled,true,"Waits while selected survivor is above combat area")
eq(SC.juggernautAutoKill.target,nil,"No unselected target chosen")
E.other2.Character:FindFirstChild("HumanoidRootPart").Position=Vector3.new(50,300,0)
frame()eq(SC.juggernautAutoKill.target,E.other2,"Advances to remaining selected player")
E.other2.Character:FindFirstChildOfClass("Humanoid").Health=0
frame()eq(SC.juggernautAutoKill.enabled,false)
button.Activated:Fire()eq(button.Text,"Kill")
print("Kill selection, owner immunity, height cutoff, target advance, automatic OFF and orientation restore verified")
