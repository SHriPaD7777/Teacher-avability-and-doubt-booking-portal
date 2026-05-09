cal
date
echo "enter your name: "
read name
i=0
while [ $i -le 1 ]
do
checking()
{
	echo "enter slot no in the format subject_teacher_slot (eg: phy_teacher1_1st)"
		read slot
		 if grep -q "$slot" booked_slots.txt; 
		 then
        	echo "Slot not available"
        	echo "select another slot"
        	else
        	echo "your slot is booked"
        	echo "$slot booked by $name">>booked_slots.txt
			echo "---------------------------------------------------"
        	cat booked_slots.txt
			echo "---------------------------------------------------"
    		fi
}
	schedule()
	{
	echo "which teacher are you looking for?"
	read -p " 1)teacher1 2)teacher2 3)multiple teacher " b
		case "$b" in
		"teacher1") cat slots1.txt 
		echo ""
			checking
		;;
		"teacher2") cat slots2.txt
		echo ""
			checking 
		;;
		"multiple teacher") 	for h in {1..2}
					do
					echo "$h teacher name"
					read z
					if [[ "$z" == "teacher1" ]]
					then
					cat slots1.txt
					echo ""
					checking
					else
					cat slots2.txt
					echo ""
					checking
					fi
					done ;;
		esac
	}
echo "-----------------------------------------------------------------"
echo "welcome to the TEACHER AVAILABILITY AND DOUBT BOOKING PORTAL"
echo "-----------------------------------------------------------------"
echo "which subject are you looking for"
echo "1)phy 2)maths"
read a
	if [[ "$a" == "phy" ]]
	then 
	schedule
	elif [[ "$a" == "maths" ]]
	then
	schedule
	else
	echo "invalid input
	pls enter the subject name eg :phy,chem,maths" 
	fi
	echo "press 2 to exit"
	read o
	if [ $o == 2 ]
	then 
	break
	fi
	done