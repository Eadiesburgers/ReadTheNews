#!/usr/bin/env bash

#The only way I can deal(?) with this, is to say it out loud in a BASH script. 

###Config###

#Person of Interest
LIST1=("Trump" "Epstein - I know, but zombie", "Starmer", "Other - Person of Poison")

#Action of person of Interest
LIST2=("Says Something Stupid" "Does Something Stupid")

###Functions##
GetInput() {
echo "Please select ONE option from each list."

echo "Who did/said something? - Select an option:"
for i in "${!LIST1[@]}"; do
  printf "%d) %s\n" "$((i+1))" "${LIST1[$i]}"
done
echo -----
read -r -p "Your choice for 'Who': " CHOICE1
echo "What did ${LIST1[$((CHOICE1-1))]} do this time?"
for i in "${!LIST2[@]}"; do
  printf "%d) %s\n" "$((i+1))" "${LIST2[$i]}"
done
read -r -p "Your choice for 'Did': " CHOICE2
if ! [[ "$CHOICE1" =~ ^[0-9]+$ ]] || (( CHOICE1 < 1 || CHOICE1 > ${#LIST1[@]} )); then
  echo "Error: Invalid selection for List 1."
  exit 1
fi

if ! [[ "$CHOICE2" =~ ^[0-9]+$ ]] || (( CHOICE2 < 1 || CHOICE2 > ${#LIST2[@]} )); then
  echo "Error: Invalid selection for List 2."
  exit 1
fi

}

Question_If_Gonna_Get_Worse_OR_Do_We_Act_Now() {
	echo "What? They actually DID SOMETHING - STILL DO NOTHING!"
}

Question_Its_OK_As_Not_Getting_Worse() {
	echo "Phew! They just SAID SOMETHING - DO NOTHING!"
}

###Begin###
Days_Left_To_Live=$RANDOM

GetInput;
for Day in $(seq 1 $Days_Left_To_Live); 
	do 
		echo "$Day of $Days_Left_To_Live"
		if [[ "${LIST2[$((CHOICE2-1))]}" == "Does Something Stupid" ]] then
			Question_If_Gonna_Get_Worse_OR_Do_We_Act_Now;
		else
			Question_Its_OK_As_Not_Getting_Worse;
		fi
	done
	
echo "***************************"
echo "RIP! - IT NO LONGER MATTERS"
echo "***************************"


