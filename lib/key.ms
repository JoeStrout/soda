// Map of Soda key names to Raylib key constants
_nameToRaylib = {}
_nameToRaylib["a"] = raylib.KEY_A
_nameToRaylib["b"] = raylib.KEY_B
_nameToRaylib["c"] = raylib.KEY_C
_nameToRaylib["d"] = raylib.KEY_D
_nameToRaylib["e"] = raylib.KEY_E
_nameToRaylib["f"] = raylib.KEY_F
_nameToRaylib["g"] = raylib.KEY_G
_nameToRaylib["h"] = raylib.KEY_H
_nameToRaylib["i"] = raylib.KEY_I
_nameToRaylib["j"] = raylib.KEY_J
_nameToRaylib["k"] = raylib.KEY_K
_nameToRaylib["l"] = raylib.KEY_L
_nameToRaylib["m"] = raylib.KEY_M
_nameToRaylib["n"] = raylib.KEY_N
_nameToRaylib["o"] = raylib.KEY_O
_nameToRaylib["p"] = raylib.KEY_P
_nameToRaylib["q"] = raylib.KEY_Q
_nameToRaylib["r"] = raylib.KEY_R
_nameToRaylib["s"] = raylib.KEY_S
_nameToRaylib["t"] = raylib.KEY_T
_nameToRaylib["u"] = raylib.KEY_U
_nameToRaylib["v"] = raylib.KEY_V
_nameToRaylib["w"] = raylib.KEY_W
_nameToRaylib["x"] = raylib.KEY_X
_nameToRaylib["y"] = raylib.KEY_Y
_nameToRaylib["z"] = raylib.KEY_Z
_nameToRaylib["0"] = raylib.KEY_ZERO
_nameToRaylib["1"] = raylib.KEY_ONE
_nameToRaylib["2"] = raylib.KEY_TWO
_nameToRaylib["3"] = raylib.KEY_THREE
_nameToRaylib["4"] = raylib.KEY_FOUR
_nameToRaylib["5"] = raylib.KEY_FIVE
_nameToRaylib["6"] = raylib.KEY_SIX
_nameToRaylib["7"] = raylib.KEY_SEVEN
_nameToRaylib["8"] = raylib.KEY_EIGHT
_nameToRaylib["9"] = raylib.KEY_NINE
_nameToRaylib["-"] = raylib.KEY_MINUS
_nameToRaylib["="] = raylib.KEY_EQUAL
_nameToRaylib["["] = raylib.KEY_LEFT_BRACKET
_nameToRaylib["]"] = raylib.KEY_RIGHT_BRACKET
_nameToRaylib["\"] = raylib.KEY_BACKSLASH
_nameToRaylib[","] = raylib.KEY_COMMA
_nameToRaylib["."] = raylib.KEY_PERIOD
_nameToRaylib["/"] = raylib.KEY_SLASH
_nameToRaylib[";"] = raylib.KEY_SEMICOLON
_nameToRaylib["'"] = raylib.KEY_APOSTROPHE
_nameToRaylib["`"] = raylib.KEY_GRAVE
_nameToRaylib["f1"] = raylib.KEY_F1
_nameToRaylib["f2"] = raylib.KEY_F2
_nameToRaylib["f3"] = raylib.KEY_F3
_nameToRaylib["f4"] = raylib.KEY_F4
_nameToRaylib["f5"] = raylib.KEY_F5
_nameToRaylib["f6"] = raylib.KEY_F6
_nameToRaylib["f7"] = raylib.KEY_F7
_nameToRaylib["f8"] = raylib.KEY_F8
_nameToRaylib["f9"] = raylib.KEY_F9
_nameToRaylib["f10"] = raylib.KEY_F10
_nameToRaylib["f11"] = raylib.KEY_F11
_nameToRaylib["f12"] = raylib.KEY_F12
// f13-f15 have no Raylib equivalent; omitted
_nameToRaylib["up"] = raylib.KEY_UP
_nameToRaylib["down"] = raylib.KEY_DOWN
_nameToRaylib["left"] = raylib.KEY_LEFT
_nameToRaylib["right"] = raylib.KEY_RIGHT
_nameToRaylib["[0]"] = raylib.KEY_KP_0
_nameToRaylib["[1]"] = raylib.KEY_KP_1
_nameToRaylib["[2]"] = raylib.KEY_KP_2
_nameToRaylib["[3]"] = raylib.KEY_KP_3
_nameToRaylib["[4]"] = raylib.KEY_KP_4
_nameToRaylib["[5]"] = raylib.KEY_KP_5
_nameToRaylib["[6]"] = raylib.KEY_KP_6
_nameToRaylib["[7]"] = raylib.KEY_KP_7
_nameToRaylib["[8]"] = raylib.KEY_KP_8
_nameToRaylib["[9]"] = raylib.KEY_KP_9
_nameToRaylib["[+]"] = raylib.KEY_KP_ADD
_nameToRaylib["[-]"] = raylib.KEY_KP_SUBTRACT
_nameToRaylib["[*]"] = raylib.KEY_KP_MULTIPLY
_nameToRaylib["[/]"] = raylib.KEY_KP_DIVIDE
_nameToRaylib["enter"] = raylib.KEY_KP_ENTER
_nameToRaylib["equals"] = raylib.KEY_KP_EQUAL
_nameToRaylib["clear"] = raylib.KEY_NUM_LOCK
_nameToRaylib["left shift"] = raylib.KEY_LEFT_SHIFT
_nameToRaylib["right shift"] = raylib.KEY_RIGHT_SHIFT
_nameToRaylib["left ctrl"] = raylib.KEY_LEFT_CONTROL
_nameToRaylib["right ctrl"] = raylib.KEY_RIGHT_CONTROL
_nameToRaylib["left alt"] = raylib.KEY_LEFT_ALT
_nameToRaylib["right alt"] = raylib.KEY_RIGHT_ALT
_nameToRaylib["left cmd"] = raylib.KEY_LEFT_SUPER
_nameToRaylib["right cmd"] = raylib.KEY_RIGHT_SUPER
_nameToRaylib["backspace"] = raylib.KEY_BACKSPACE
_nameToRaylib["tab"] = raylib.KEY_TAB
_nameToRaylib["return"] = raylib.KEY_ENTER
_nameToRaylib["escape"] = raylib.KEY_ESCAPE
_nameToRaylib["space"] = raylib.KEY_SPACE
_nameToRaylib["delete"] = raylib.KEY_DELETE
_nameToRaylib["insert"] = raylib.KEY_INSERT
_nameToRaylib["home"] = raylib.KEY_HOME
_nameToRaylib["end"] = raylib.KEY_END
_nameToRaylib["page up"] = raylib.KEY_PAGE_UP
_nameToRaylib["page down"] = raylib.KEY_PAGE_DOWN

// The table above names keys by physical position, because that is what
// raylib's KEY_* constants are: KEY_E means "the key where E sits on a US
// QWERTY board", which under Dvorak is the key that types ".".  We want the
// logical key, so key.pressed("e") is true when the user presses whatever key
// their layout types an "e" with.  Ask the platform where each printable
// character actually lives and rewrite those entries.
//
// GetKeyName is unimplemented on some backends (notably web), where it returns
// "" and we are stuck with the QWERTY assumption above.
_layoutSensitiveKeys = range(raylib.KEY_A, raylib.KEY_Z) +
   range(raylib.KEY_ZERO, raylib.KEY_NINE) +
   [raylib.KEY_APOSTROPHE, raylib.KEY_COMMA, raylib.KEY_MINUS, raylib.KEY_PERIOD,
    raylib.KEY_SLASH, raylib.KEY_SEMICOLON, raylib.KEY_EQUAL,
    raylib.KEY_LEFT_BRACKET, raylib.KEY_BACKSLASH, raylib.KEY_RIGHT_BRACKET,
    raylib.KEY_GRAVE]
freeze _layoutSensitiveKeys

// Re-read the keyboard layout, returning true if the platform told us anything.
// Called once as this module loads, which requires the window to already
// exist; call it again if the layout can change while the app runs.
applyKeyboardLayout = function
	"Update key names to match the current keyboard layout; return true if it worked."
	if not raylib.IsWindowReady then return false
	gotAny = false
	for keyCode in _layoutSensitiveKeys
		name = raylib.GetKeyName(keyCode)
		if name == "" then continue
		_nameToRaylib[name] = keyCode
		gotAny = true
	end for
	return gotAny
end function

applyKeyboardLayout

// The raylib key code for the named key under the current layout, or null if
// there is no such key.  Callers that must poll raylib directly (the console,
// for its control chords) need this to avoid re-deriving the layout.
codeForName = function(keyName)
	"Return the raylib key code for the named key, or null if there is none."
	if not _nameToRaylib.hasIndex(keyName) then return null
	return _nameToRaylib[keyName]
end function

// Joysticks and gamepads are read raw, through the joystick module: button N
// and axis N are whatever the device reports as such, with no remapping to an
// Xbox-style layout.  This works for any device, mapped or not, and matches
// Mini Micro.  Soda numbers joysticks from 1 (as in "joystick 1 button 0"),
// while the joystick module numbers them from 0.

// Analog sticks rarely rest at exactly zero, so "Horizontal" and "Vertical"
// ignore small deflections.  (Raw "JoyAxisN" readings are not dead-zoned.)
axisDeadZone = 0.19

// Raw axes are reported exactly as the device gives them, so a Y axis (stick
// or D-pad) is usually +1 for down.  Which axes are Y axes varies by device,
// so only "Vertical" flips its reading, to make +1 up like the arrow keys.

// Read the given axis on whichever connected joystick is pushed hardest.
_anyJoyAxis = function(axisNum)
	"Return the value of the given axis on whichever joystick is pushed hardest."
	result = 0
	for i in range(0, 7)
		if not joystick.isPresent(i) then continue
		value = joystick.axis(i, axisNum)
		if abs(value) > abs(result) then result = value
	end for
	return result
end function

// "Horizontal" and "Vertical" need each joystick's main directional input,
// but which raw axes those are varies by device and platform (Firefox and
// desktop, for example, can number the same pad's axes differently).  So we
// watch each joystick and remember which axes have ever been pushed past the
// dead zone ("live" axes; a resting axis jitters slightly, so exact zero is
// too strict).  An X/Y pair is always two adjacent axes, but not at any
// particular parity (Firefox reports one pad's D-pad as axes 3 and 4), so
// the lowest pair of adjacent live axes is taken as horizontal and vertical.
// Until such a pair is seen, the lowest live axis is taken as horizontal
// (we can't tell whether it is X or Y) and vertical reads 0; until anything
// is pushed, both read 0.  Once the player starts using the device, this
// quickly settles on its lowest live pair.
// One list of live axis indexes (ascending) per joystick slot:
_liveAxes = []
for i in range(0, 7)
	_liveAxes.push []
end for

// Update and return the live axes of joystick i (0-based), or null if it is
// not connected.  A disconnected joystick's history is forgotten, so the
// next device in that slot starts fresh.
_updateLiveAxes = function(i)
	if not joystick.isPresent(i) then
		if _liveAxes[i] then _liveAxes[i] = []
		return null
	end if
	live = _liveAxes[i]
	n = joystick.axisCount(i)
	if n == 0 then return live
	for a in range(0, n - 1)
		if live.indexOf(a) != null then continue
		if abs(joystick.axis(i, a)) < axisDeadZone then continue
		live.push a
		live.sort
	end for
	return live
end function

// Return the main [horizontal, vertical] axis indexes for a list of live
// axes (see above); either may be null if not yet known.
_mainAxisPair = function(live)
	if not live then return [null, null]
	for a in live
		if live.indexOf(a + 1) != null then return [a, a + 1]
	end for
	return [live[0], null]
end function

// Read the main horizontal (which=0) or vertical (which=1) axis, raw, on
// whichever joystick is pushed hardest.
_mainJoyAxis = function(which)
	result = 0
	for i in range(0, 7)
		live = _updateLiveAxes(i)
		if live == null then continue
		axisNum = _mainAxisPair(live)[which]
		if axisNum == null then continue
		value = joystick.axis(i, axisNum)
		if abs(value) > abs(result) then result = value
	end for
	return result
end function

// Apply the dead zone to an axis reading.
_deadZoned = function(value)
	if abs(value) < axisDeadZone then return 0
	return value
end function

pressed = function(keyName)
	"Return whether the named key, mouse button, or joystick button is down."
	if keyName[:6] == "mouse " and keyName.len >= 7 then
		// Special case: mouse buttons
		btnNum = val(keyName[6])
		return raylib.IsMouseButtonDown(btnNum)
	end if
	if keyName[:9] == "joystick " then
		// Two forms: "joystick button N" checks every connected joystick,
		// while "joystick K button N" checks joystick K only (1-based).
		words = keyName.split(" ")
		buttonNum = val(words[-1])
		if words[1] == "button" then
			for i in range(0, 7)
				if joystick.buttonDown(i, buttonNum) then return true
			end for
			return false
		end if
		joyNum = val(words[1]) - 1
		if joyNum < 0 then return false
		return joystick.buttonDown(joyNum, buttonNum)
	end if
	if not _nameToRaylib.hasIndex(keyName) then
		print "Invalid key name in key.pressed: " + keyName
		print "Valid names: " + _nameToRaylib.indexes
		print stackTrace
		exit
	end if
	return raylib.IsKeyDown(_nameToRaylib[keyName])
end function

keyQueue = []

available = function
	"Return whether a keypress is waiting to be read with key.get."
	if keyQueue then return true
	nextCharCode = raylib.GetCharPressed
	if nextCharCode == 0 then return false
	keyQueue.push char(nextCharCode)
	return true
end function

get = function
	"Return the next key typed, waiting for one if necessary."
	while true
		if keyQueue then return keyQueue.pull
		result = raylib.GetCharPressed
		if result then return char(result)
		yield
	end while
end function

// Empty the queue in place: other code (Mini Micro's Console) holds a
// reference to this very list, and rebinding would leave it holding the old one.
clear = function
	"Discard any keypresses waiting in the queue."
	while keyQueue.len
		keyQueue.pop
	end while
end function

// Axis names:
//	"Horizontal"	arrow keys, A/D, or the main X axis of any joystick; +1 is right
//	"Vertical"		arrow keys, W/S, or the main Y axis of any joystick; +1 is up
//					(the lowest adjacent pair seen in use; see _liveAxes above.
//					The Y axis is flipped, as joysticks report +1 down)
//	"JoyAxisN"		raw axis N (1-based) of whichever joystick is pushed hardest
//	"JoyKAxisN"		raw axis N (1-based) of joystick K (1-based)
//					(raw means unflipped: a Y axis is usually +1 down)
//	"Mouse X"		mouse movement since the last frame, in pixels; positive is right
//	"Mouse Y"		mouse movement since the last frame, in pixels; positive is up
//					(these work whether or not the mouse is locked)
//	"Mouse ScrollWheel"
//  "Tilt X" (etc.) device tilt (not currently supported, always returns 0)
// The `smoothed` parameter is accepted for Mini Micro compatibility, but
// inputs are currently reported raw.
axis = function(axisName="Horizontal", smoothed=1)
	"Return the value of the named input axis, from keys, gamepads, or the mouse."
	if axisName == "Mouse ScrollWheel" then return raylib.GetMouseWheelMove
	if axisName == "Mouse X" then return raylib.GetMouseDelta.x
	if axisName == "Mouse Y" then return -raylib.GetMouseDelta.y	// (raylib is y-down)
	if axisName == "Horizontal" then
		// Check arrow keys, then WASD, then all gamepads.
		if pressed("left") or pressed("a") then return -1
		if pressed("right") or pressed("d") then return 1
		return _deadZoned(_mainJoyAxis(0))
	end if
	if axisName == "Vertical" then
		if pressed("down") or pressed("s") then return -1
		if pressed("up") or pressed("w") then return 1
		return -_deadZoned(_mainJoyAxis(1))
	end if
	if axisName[:7] == "JoyAxis" then
		axisNum = val(axisName[7:]) - 1
		if axisNum < 0 then return 0
		return _anyJoyAxis(axisNum)
	end if
	if axisName[:3] == "Joy" and axisName.indexOf("Axis") != null then
		p = axisName.indexOf("Axis")
		joyNum = val(axisName[3:p]) - 1
		axisNum = val(axisName[p+4:]) - 1
		if joyNum < 0 or axisNum < 0 then return 0
		return joystick.axis(joyNum, axisNum)
	end if
	if axisName[:5] == "Tilt " then return 0		
	print "key.axis: unsupported axis name " + axisName
	return 0
end function

// Special keys that don't normally generate characters in Raylib,
// and the character codes we want them to generate in Soda:
_extraKeys = {}
_extraKeys[raylib.KEY_TAB] = 9
_extraKeys[raylib.KEY_BACKSPACE] = 8
_extraKeys[raylib.KEY_DELETE] = 127
_extraKeys[raylib.KEY_LEFT] = 17
_extraKeys[raylib.KEY_RIGHT] = 18
_extraKeys[raylib.KEY_UP] = 19
_extraKeys[raylib.KEY_DOWN] = 20
_extraKeys[raylib.KEY_HOME] = 1
_extraKeys[raylib.KEY_END] = 5
_extraKeys[raylib.KEY_ESCAPE] = 27
_extraKeys[raylib.KEY_ENTER] = 10
_extraKeys[raylib.KEY_KP_ENTER] = 10
freeze _extraKeys


// In order to make all keys work properly, including ones that Raylib
// doesn't return from GetCharPressed, call this on every frame:
update = function
	"Queue keys (like arrows and tab) that raylib does not report as characters; call each frame."
	for kcode in _extraKeys.indexes
		if raylib.IsKeyPressed(kcode) then keyQueue.push char(_extraKeys[kcode])
	end for
end function

if locals == globals then
	import "soda"
	globals.key = locals  // (so we're testing this stuff, not separate import)
	print "Testing key.get: " 
	while true
		k = get
		print "Pressed code " + k.code + ": " + k
	end while
end if


