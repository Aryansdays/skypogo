extends Resource

class_name HighScoreRes
@export var highscore:int=0


const score_path:String="user://skypogo.tres"
static func load_or_create()->HighScoreRes:
	var hsr:HighScoreRes=null
	if ResourceLoader.exists(score_path):
		hsr= load(score_path)
		if hsr: return hsr
	hsr=HighScoreRes.new()
	hsr.save()
	return hsr




func save()->void:
	ResourceSaver.save(self,score_path)

func check_and_update(score:int)->bool:
	if score>highscore:
		highscore=score
		save()
		return true
	return false
