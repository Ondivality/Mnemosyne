cardLoc="$HOME/Desktop/notes/Flashcards"

addCard() {
	[[ -z $1 ]] && {
		echo "Error! No card deck specified."
		return 1
	}
	local cards=1
	for file in ~/$cardLoc/$1/; do
		(( cards=cards+1 ))
	done
	(( cards=cards/2 ))
	mkdir -p ${cardLoc}/$1/
	touch $cardLoc/$1/${cards}.md
	nvim $cardLoc/$1/${cards}.md
	touch $cardLoc/$1/${cards}Answer.md
	nvim $cardLoc/$1/${cards}Answer.md
}

card() {
	[[ -z $1 ]] && {
		echo "Error! No card deck specified."
		return 1
	}
	local cards=0
	for file in ~/$cardLoc/$1/; do
		(( cards++ ))
	done
	ran=$((1 + $RANDOM % $cards))
	nvim $cardLoc/$1/${cards}.md
	nvim $cardLoc/$1/${cards}Answer.md
}
