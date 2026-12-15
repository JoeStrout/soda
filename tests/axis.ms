// Test app for key.axis

import "soda"

fileInFolder = function(folderName, fileName)
	folderPath = file.child("assets", folderName)
	if not file.exists(folderPath) then
		print "Folder """ + folderPath + """ not found."
		exit
	end if
	filePath = file.child(folderPath, fileName)
	if not file.exists(filePath) then
		print "File """ + filePath + """ not found."
		exit
	end if
	return filePath
end function

print "key.axis and key.pressed Test"
print "Use WASD, arrow keys, or any joystick/gamepad."
print "See the ball move accordingly."
print "Joystick input is raw: button numbers depend on the device, and"
print "Horizontal/Vertical use the lowest pair of adjacent axes you have pushed,"
print "so push the stick or D-pad around a bit first."

Ball = new Sprite
Ball.image = file.loadImage(fileInFolder("images", "soda-128.png"))
display(4).sprites.push Ball

lastButtons = []
lastPairs = []

while true
	Ball.x = 480 + 400 * key.axis("Horizontal")	// or key.axis("JoyAxis1"), etc.
	Ball.y = 320 + 240 * key.axis("Vertical")
	
	// Buttons 0-3 nudge the ball; which physical buttons these are varies.
	if key.pressed("joystick button 0") then Ball.x = Ball.x + 50
	if key.pressed("joystick button 1") then Ball.y = Ball.y - 50
	if key.pressed("joystick button 2") then Ball.y = Ball.y + 50
	if key.pressed("joystick button 3") then Ball.x = Ball.x - 50

	// Report which buttons are down, when that changes.
	buttons = []
	for btn in range(0, 31)
		if key.pressed("joystick button " + btn) then buttons.push btn
	end for
	if buttons != lastButtons then
		if buttons then print "joystick buttons down: " + buttons.join(", ")
		lastButtons = buttons
	end if
	
	// Report which axes each joystick is using for Horizontal/Vertical, when
	// that changes.  (This peeks at key.ms internals, just for testing.)
	pairs = []
	for j in range(0, 7)
		pairs.push key._mainAxisPair(key._liveAxes[j])
	end for
	if pairs != lastPairs then
		for j in pairs.indexes
			if lastPairs and pairs[j] == lastPairs[j] then continue
			if pairs[j][0] == null then continue
			vert = "(not yet known)"
			if pairs[j][1] != null then vert = "JoyAxis" + (pairs[j][1] + 1)
			print "joystick " + (j+1) + " (" + joystick.name(j) + "): Horizontal = JoyAxis" +
			  (pairs[j][0] + 1) + ", Vertical = " + vert
		end for
		lastPairs = pairs
	end if
	
	if key.pressed("space") then print display(4).sprites
	
	yield
end while
