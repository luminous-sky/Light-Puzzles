class_name ColorModel
extends Node
## Provides color functions for lasers.

## RGB additive colors using bitwise operators
enum RGB {
	NONE = 0,
	RED = 1,
	GREEN = 2,
	BLUE = 4,
	YELLOW = RED | GREEN,
	MAGENTA = RED | BLUE,
	CYAN = GREEN | BLUE,
	WHITE = RED | GREEN | BLUE,
}

## Adds two RGB colors together
static func add_rgb(c1: RGB, c2: RGB) -> RGB:
	return (c1 | c2) as RGB


## Subtracts the second RGB color from the first RGB color
static func sub_rgb(c1: RGB, c2: RGB) -> RGB:
	return (c1 & (~c2)) as RGB


## Splits an RGB color into its base components in [R, G, B, Yellow, Magenta, Cyan, White] format
static func split_rgb(c: RGB) -> Array[RGB]:
	return [
		(c & RGB.RED) as RGB,
		(c & RGB.GREEN) as RGB,
		(c & RGB.BLUE) as RGB,
		(c & RGB.YELLOW) as RGB,
		(c & RGB.MAGENTA) as RGB,
		(c & RGB.CYAN) as RGB,
		(c & RGB.WHITE) as RGB,
	]


## Inverts an RGB color
static func invert_rgb(c: RGB) -> RGB:
	return sub_rgb(RGB.WHITE, c)
