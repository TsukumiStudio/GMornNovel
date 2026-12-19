extends RefCounted
## Sorted, inclusive frame ranges. Overlaps prefer the first active cue.
var _cues: Array
var _chapters: Array
var _index := 0
var _frame := -1

func _init(cues: Array, chapters: Array = []) -> void:
	_cues = cues
	_chapters = chapters

func cue_at(frame: int) -> int:
	if frame < _frame:
		_index = 0
	_frame = frame
	while _index < _cues.size() and frame > int(_cues[_index].end):
		_index += 1
	if _index < _cues.size() and frame >= int(_cues[_index].start):
		return _index
	return -1

func next_chapter(frame: int, last: int) -> int:
	for chapter in _chapters:
		if int(chapter) > frame:
			return mini(int(chapter), last)
	return last
