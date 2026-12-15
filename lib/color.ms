
clear = "#00000000"
black = "#000000"
white = "#FFFFFF"
gray = "#808080"
silver = "#C0C0C0"
maroon = "#800000"
red = "#FF0000"
olive = "#808000"
yellow = "#FFFF00"
orange = "#FF8000"
green = "#008000"
lime = "#00FF00"
teal = "#008080"
aqua = "#00FFFF"
navy = "#000080"
blue = "#0000FF"
purple = "#800080"
fuchsia = "#FF00FF"
brown = "#996633"
pink = "#FF8080"


// Convert a hex digit character to its numeric value (0-15).
hexDigitVal = function(c)
	"Return the numeric value (0-15) of a single hex digit character."
	code = c.code
	if code >= 48 and code <= 57 then return code - 48
	if code >= 65 and code <= 70 then return code - 55
	if code >= 97 and code <= 102 then return code - 87
	return 0
end function

// Convert a Mini Micro color string ("#RRGGBB" or "#RRGGBBAA")
// to a numeric [r, g, b, a] list.
toList = function(s)
	"Convert a color string (#RRGGBB or #RRGGBBAA) to an [r, g, b, a] list."
	if s isa list then return s
	if not s isa string or s.len < 7 or s[0] != "#" then return [255, 255, 255, 255]
	r = hexDigitVal(s[1]) * 16 + hexDigitVal(s[2])
	g = hexDigitVal(s[3]) * 16 + hexDigitVal(s[4])
	b = hexDigitVal(s[5]) * 16 + hexDigitVal(s[6])
	if s.len >= 9 then
		a = hexDigitVal(s[7]) * 16 + hexDigitVal(s[8])
	else
		a = 255
	end if
	return [r, g, b, a]
end function

// Two-digit hex for every byte value, so fromList is a lookup per channel
// (it is on the hot path of PixelDisplay.pixel, among other places).
_makeHexBytes = function
	"Return a list of two-digit hex strings for every byte value 0-255."
	digits = "0123456789ABCDEF"
	result = []
	for i in range(0, 255)
		result.push digits[floor(i / 16)] + digits[i % 16]
	end for
	return result
end function
_hexByte = _makeHexBytes
freeze _hexByte

// Clamp a channel value to 0-255, as Mini Micro does (an index into the hex
// table would otherwise crash above 255 and silently wrap below 0).
_clamp = function(v)
	if v < 0 then return 0
	if v > 255 then return 255
	return v
end function

// Convert a numeric [r, g, b, a] list or map to a color string.
fromList = function(rgbaList)
	"Convert an [r, g, b, a] list (or r/g/b/a map) to a color string."
	hb = _hexByte
	if rgbaList isa map then
		r = rgbaList.r; g = rgbaList.g; b = rgbaList.b; a = rgbaList.a
		if r < 0 or r > 255 or g < 0 or g > 255 or b < 0 or b > 255 or a < 0 or a > 255 then
			r = _clamp(r); g = _clamp(g); b = _clamp(b); a = _clamp(a)
		end if
		return "#" + hb[r] + hb[g] + hb[b] + hb[a]
	end if
	s = ["#"]
	for value in rgbaList
		if value < 0 or value > 255 then value = _clamp(value)
		s.push hb[value]
	end for
	return s.join("")
end function

rgba = function(r, g, b, a=255)
	"Return a #RRGGBBAA color string from the given red, green, blue, and alpha (0-255)."
	if r < 0 or r > 255 or g < 0 or g > 255 or b < 0 or b > 255 or a < 0 or a > 255 then
		r = _clamp(r); g = _clamp(g); b = _clamp(b); a = _clamp(a)
	end if
	return "#" + _hexByte[r] + _hexByte[g] + _hexByte[b] + _hexByte[a]
end function

// rgb: same as rgba, but with alpha defaulting to fully opaque (255).
rgb = function(r, g, b)
	"Return a #RRGGBB color string from the given red, green, and blue (0-255)."
	if r < 0 or r > 255 or g < 0 or g > 255 or b < 0 or b > 255 then
		r = _clamp(r); g = _clamp(g); b = _clamp(b)
	end if
	return "#" + _hexByte[r] + _hexByte[g] + _hexByte[b]
end function

// Interpolate between two colors: t <= 0 gives c1, t >= 1 gives c2, and
// anything between mixes them.  t defaults to halfway, as in Mini Micro 1.
lerp = function(c1, c2, t=0.5)
	"Return a color interpolated between c1 and c2 by t (0-1)."
	return fromList(raylib.ColorLerp(c1, c2, t))
end function

// HSV, with every channel 0-255 (hue included), as in Mini Micro 1.  These
// follow Unity's Color.HSVToRGB and RGBToHSV, branch for branch, so results
// match Mini Micro 1 exactly.
hsv = function(h, s, v, a=255)
	"Return a color string from hue, saturation, value, and alpha (all 0-255)."
	h = (h / 255) * 6
	h = h - floor(h / 6) * 6
	s = s / 255; v = v / 255
	i = floor(h); f = h - i
	p = v * (1 - s); q = v * (1 - s * f); t = v * (1 - s * (1 - f))
	if i == 0 then
		c = [v, t, p]
	else if i == 1 then
		c = [q, v, p]
	else if i == 2 then
		c = [p, v, t]
	else if i == 3 then
		c = [p, q, v]
	else if i == 4 then
		c = [t, p, v]
	else
		c = [v, p, q]
	end if
	return rgba(round(c[0] * 255), round(c[1] * 255), round(c[2] * 255), round(a))
end function

toListHSV = function(c)
	"Convert a color string to an [h, s, v, a] list (all 0-255)."
	rgbaList = toList(c)
	r = rgbaList[0] / 255; g = rgbaList[1] / 255; b = rgbaList[2] / 255
	if b > g and b > r then
		offset = 4; dom = b; c1 = r; c2 = g
	else if g > r then
		offset = 2; dom = g; c1 = b; c2 = r
	else
		offset = 0; dom = r; c1 = g; c2 = b
	end if
	h = 0; s = 0
	if dom != 0 then
		small = c1
		if c2 < small then small = c2
		diff = dom - small
		if diff != 0 then
			s = diff / dom
			h = offset + (c1 - c2) / diff
		else
			h = offset + (c1 - c2)
		end if
		h = h / 6
		if h < 0 then h = h + 1
	end if
	return [round(h * 255), round(s * 255), round(dom * 255), rgbaList[3]]
end function

fromListHSV = function(hsvaList)
	"Convert an [h, s, v] or [h, s, v, a] list (all 0-255) to a color string."
	a = 255
	if hsvaList.len > 3 then a = hsvaList[3]
	return hsv(hsvaList[0], hsvaList[1], hsvaList[2], a)
end function
