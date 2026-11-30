-- ===== THE ARROW OF THE MENU: set the place here =====
-- ARROW_X     the x of the box of the arrow (28 px wide), the middle of its slide.
--             The tip of the triangle is 22.9 px from the left edge of the box and the
--             buttons start at x = 45, so ARROW_X = 45 - 22.9 = 22.1 puts the tip on
--             the left edge of the buttons; bigger goes into the button, smaller away.
--             Now 24.5: the tip 2.4 px inside on average, as in the original game.
-- ARROW_SLIDE how far the arrow slides to the left and to the right (px).
-- ARROW_SPEED how fast it slides: the step of the sine per frame (0.2 = one slide
--             back and forth in about 31 frames, half a second at 60 fps); bigger is faster.
local ARROW_X = 33
local ARROW_SLIDE = 3
local ARROW_SPEED = 0.1
-- =====================================================

local fade = 255
-- The fade of the menu out of black (assets/misc/fade.lua).
local fadeIn = nil
-- The welcome block blinks: it fades to nothing and back every few seconds,
-- as in the game. The plate, its border and the text fade as ONE piece (see
-- `drawWelcome`), so the text is never left hanging on the picture after the
-- plate has gone. At the bottom of the blink the block is fully gone: alpha 0
-- and not drawn at all (`drawAll`). After 26 s of the menu it goes for good;
-- the flag keeps the stopped pulse timer from bringing it back.
local welanim = 255
local step = -10
local delay_time = 4000
local welcomeHidden = false
local cos = math.cos
local arrowX = ARROW_X
local arrowStep = 0
local welsel = false

require("assets/misc/safe")

-- The background video of the menu. It is started safely: if the video does
-- not fit into the memory of the PSP, the menu simply shows the black
-- background instead of crashing.
-- This file runs as a scene only when the game comes to the main menu from
-- the game itself (the start, the pause menu, the end of an episode): the
-- menus next to it (episodes, extras, settings) come back inside its loop.
-- So here the menu starts over: its video and its music from the beginning.
stopMenuVideo()
MENU_VIDEO.frame = 0
safePlayMenuVideo("assets/ui/mcsm_mainmenu.pmp")

ui_enabled = true
debugoverlay.loadSettings()

local colorWhite = Color.new(255, 255, 255)

local timered = timer.create()
local welanim_duration = timer.create()
local welanimTick = 0   -- the frame counter for the running text of the block

local buttonsList = {
	{ k = "play" },
	{ k = "episodes" },
	{ k = "extras" },
	{ k = "settings" },
}

local selectedButton = 1

function menuTransition(time)
	-- Время в кадрах
	-- 60 кадров = 1 секунда
	local i = time
	while i > 0 do
		i = i - 1

		screen.clear()
		if PMP.getFrame(videoFrame) then
			Image.draw(videoFrame, 0, 0)
		end
		screen.flip()
	end
end

local function drawButtons()
	drawMenuButtons(#buttonsList, selectedButton, 45, 25, function(i) return ui[buttonsList[i].k] end)
end

-- The block of the welcome: the plate, its border and the two lines of the
-- text. The text is broken into lines by words and aligned to the LEFT
-- edge of the block, so it fits into the block with any language and with
-- any font: a line that is too long scrolls inside the block instead of
-- running over its edge.
local WEL = { x = 267, y = 150, w = 180, h = 95 }
local WEL_TEXT_X = WEL.x + 6
local WEL_TEXT_W = WEL.w - 12
local WEL_TOP = WEL.y + 5

local function drawWelcome(welcolor, alpha)
	-- The plate keeps its share of the alpha (155 of 255, the border 200) and
	-- fades together with the text. A fixed `alpha - 100` made the plate go
	-- before the text, so at the bottom of the blink the text hung on the
	-- picture on its own.
	local plateA = math.floor(alpha * 155 / 255)
	local borderA = math.floor(alpha * 200 / 255)
	screen.filledRect(WEL.x, WEL.y - 1, WEL.w, 1, Color.new(255, 255, welcolor), 0, borderA)
	screen.filledRect(WEL.x, WEL.y + WEL.h - 1, WEL.w, 1, Color.new(255, 255, welcolor), 0, borderA)
	screen.filledRect(WEL.x - 1, WEL.y, 1, WEL.h, Color.new(255, 255, welcolor), 0, borderA)
	screen.filledRect(WEL.x + WEL.w - 1, WEL.y, 1, WEL.h, Color.new(255, 255, welcolor), 0, borderA)

	screen.filledRect(WEL.x, WEL.y, WEL.w, WEL.h, Color.new(74, 125, 110), 0, plateA)

	-- The two texts of the block. The first one is on the top, the second
	-- one is on the bottom of the block, and both are aligned to the left
	-- edge of the block.
	local textColor = Color.new(255, 255, welcolor, alpha)
	local shadowColor = Color.new(0, 0, 0, alpha)
	local lineH = intraFont.textH(font) + 4

	local function drawLeft(y, text)
		local lines = wrapText(text, font, 1, WEL_TEXT_W)
		local blockH = #lines * lineH
		local ty = y - math.floor(blockH / 2)
		for i, line in ipairs(lines) do
			drawBoxedText(WEL_TEXT_X, ty + (i - 1) * lineH, WEL_TEXT_W, line,
				textColor, shadowColor, font, 1, welanimTick, false)
		end
	end

	drawLeft(WEL.y + 24, ui.welcome)
	drawLeft(WEL.y + WEL.h - 22, ui.welcome_sub)
end

local function drawAll()
		drawButtons()
		Image.draw(spritesheet, arrowX, 27, 28, 46, colorWhite, 454, 0, 11, 19)
		Image.draw(spritesheet, arrowX, 92, 28, 46, colorWhite, 454, 0, 11, 19)

		local welcolor = welsel and 183 or 255

		if welanim > 0 then
			drawWelcome(welcolor, welanim)
		end

		-- Bottom hint: cross = select (aligned with text)
		drawHintRow({ { "cross", ui.select } }, HINT_LEFT_X)
		debugoverlay.draw()
end

-- The video decodes its first frame while the screen is black. Nothing is
-- drawn over that black: the menu comes out of black as a whole, the black
-- over the interface too, so no part of the screen appears before the fade.
waitMenuVideo(nil)

function stop_sound(channel)
	if sound.state(channel).state ~= "stopped" then
		sound.stop(channel)
	end
end

-- The music of the menu loops (the flag loop of sound.playEasy). It starts
-- from the beginning here, whatever the channel held before (the music of the
-- pause menu, of an episode, or this music started at boot): the channel is
-- emptied, so the stream is opened again at its start. The menus next to this
-- one never touch it, so there it goes on.
sound.unloadEasy(5)
sound.playEasy("assets/sounds/bg.at3", 5, true, false, (menumusic or 10) * 10)

while true do
	welanimTick = welanimTick + 1
	screen.clear()
	buttons.read()
	if PMP.getFrame(videoFrame) then
		Image.draw(videoFrame, 0, 0)
	end

	-- The menu comes out of black (ui_menuMain_show, or ui_keyArt_show when
	-- it comes back from the episodes). The black goes over the whole frame,
	-- the interface too (below): everything comes out of black together.
	if fade_enabled == 1 then
		if not fadeIn then fadeIn = Fade.start(Fade.MENU_SHOW, false) end
		fade = fadeIn:alpha()
	end

	if timer.time(timered) == 0 then
		timer.start(timered)
	end

	if timer.time(welanim_duration) == 1 then
		timer.start(welanim_duration)
	end

	if not welcomeHidden and timer.time(welanim_duration) >= 26000 then
		-- The welcome block has had its 26 s of the menu. Its timer is
		-- stopped, and the flag keeps the pulse below from stepping on the
		-- stopped value and starting the block again.
		welcomeHidden = true
		welanim = 0
		welsel = false
		timer.stop(timered)
	end

	if not welcomeHidden and timer.time(timered) >= delay_time then
		welanim = welanim + step
		if welanim >= 255 then
			welanim = 255
			step = -10
			timer.reset(timered)
		elseif welanim <= 0 then
			-- 0, not 1: the bottom of the blink is a block that is not on the
			-- screen at all, not a faint plate with readable text.
			welanim = 0
			step = 10
			timer.reset(timered)
		end
	end

	if buttons.pressed(buttons.right) and not welsel and selectedButton == #buttonsList and welanim > 50  then
		welsel = true
		sound.playEasy("assets/sounds/select.wav", sound.WAV_1, false, false, uiLevel * 10)
	end
	
	if buttons.pressed(buttons.left) and welsel then
		welsel = false
		sound.playEasy("assets/sounds/select.wav", sound.WAV_1, false, false, uiLevel * 10)
	end

	if not welsel then
		if buttons.pressed(buttons.up) and selectedButton > 1 then
			selectedButton = selectedButton - 1
			sound.playEasy("assets/sounds/select.wav", sound.WAV_1, false, false, uiLevel * 10)
		end
		if buttons.pressed(buttons.down) and selectedButton < #buttonsList and not welsel then
			selectedButton = selectedButton + 1
			sound.playEasy("assets/sounds/select.wav", sound.WAV_1, false, false, uiLevel * 10)
		end
	end

	if buttons.pressed(buttons.triangle) then
		LUA.quit()
	end

	arrowStep = arrowStep + ARROW_SPEED
	arrowX = ARROW_X + cos(arrowStep) * ARROW_SLIDE
	if arrowStep >= 360 then
		arrowStep = 0
	end

local function doFadeOut(alreadyBlack)
	-- The menu goes to black (ui_keyArt_hide). A screen that already faded
	-- itself to black (the episode popup, on the way to the episode menu)
	-- leaves the menu behind it black, so there is nothing more to fade.
	if fadeIn then fadeIn:cancel() end
	if not alreadyBlack then
		Fade.run(Fade.KEYART_HIDE, function()
			if PMP.getFrame(videoFrame) then
				Image.draw(videoFrame, 0, 0)
			end
			drawAll()
		end, true)
	end
	fade = 255
	-- The video of the menu is stopped: the engine frees the texture of its
	-- frame, so the memory is not eaten by the menus that are opened again.
	stopMenuVideo()
	System.GC()
	LUA.sleep(200)
	fade_enabled = 0
	-- The popup already played its click when the episode was chosen.
	if not alreadyBlack then
		sound.playEasy("assets/sounds/click.wav", sound.WAV_1, false, false, uiLevel * 10)
	end
	ui_enabled = false
	screen.flip()
	menuTransition(11)
	ui_enabled = true
end

-- Back from a screen opened with doFadeOut: the menu comes out of black.
local function comeBack(seconds)
	fade = 255
	-- The screen behind is black: the menu comes out of black with the first
	-- frame of its video, never with the frame of the screen left. Nothing is
	-- drawn on that black: the whole frame comes out of it with the fade.
	waitMenuVideo()
	fade_enabled = 1
	if fadeIn then fadeIn:cancel() end
	fadeIn = Fade.start(seconds, false)
end

	if buttons.pressed(buttons.cross) then
		if welsel then
			doFadeOut()
			dofile("assets/misc/extras.lua")
			comeBack(Fade.MENU_SHOW)
		else
			if selectedButton == 1 then
				doFadeOut()
				local epmenu = dofile("assets/ui/epmenu/epmenu.lua")
				if epmenu == 1 then
					break
				end
				comeBack(Fade.KEYART_SHOW)
			elseif selectedButton == 2 then
				-- Episodes: open the popup list of episodes (official
				-- Menu_EpisodeSelect data). It overlays the still-running menu
				-- video, so no fade-out is needed. On confirm it hands the chosen
				-- episode to epmenu, exactly like the Play button does.
				sound.playEasy("assets/sounds/click.wav", sound.WAV_1, false, false, uiLevel * 10)
				local choice = dofile("assets/misc/episodes_popup.lua")
				if choice and choice.action == "start" then
					wr("lastep", tostring(choice.episode))
					doFadeOut(choice.black)
					local epmenu = dofile("assets/ui/epmenu/epmenu.lua")
					if epmenu == 1 then
						break
					end
					comeBack(Fade.KEYART_SHOW)
				end
			elseif selectedButton == 3 then
				doFadeOut()
				dofile("assets/misc/extras.lua")
				comeBack(Fade.MENU_SHOW)
			elseif selectedButton == 4 then
				fade_enabled = 0
				sound.playEasy("assets/sounds/click.wav", sound.WAV_1, false, false, uiLevel * 10)
				ui_enabled = false
				screen.flip()
				menuTransition(11)
				ui_enabled = true
				dofile("assets/misc/settings.lua")
			end
		end
	end

	if ui_enabled then
		drawAll()
	end

	-- The black of the fade is drawn last, over the interface as well: a fade
	-- covers everything on the screen, whichever direction it goes.
	if fade_enabled == 1 and fade > 0 then
		Fade.cover(fade)
	end

	screen.flip()
end
