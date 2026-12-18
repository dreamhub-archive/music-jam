world
	name = "Ku-JiJi (Version 6)"
	hub = "Kujila.KujilasKu-JiJi"
	version = 6

client
	script = "<STYLE>BODY {background: black; color: white}  IMG.icon{width:32;height:32}</STYLE>"
	default_verb_category = "Ku-JiJi"
	command_text = "Say "

m/movable
	var
		faceicon
		counter
mob
	host_verbs
		verb
			Boot(mob/M in world,reason as message|null)//this will kick an unruly person off your server
				set category="Host Verbs"
				set name = "Boot"
				set desc="(mob, \[reason]) Boot a troublemaker out of your server"
				if(M == usr)
					usr << "<b>You can't boot yourself!"
					return
				var/list/L = new
				L += "Yes"
				L += "No"
				var/answer = input("Are you sure about booting [M]?") in L
				switch(answer)
					if("Yes")
						M << "You have been booted by [src] because [reason]"
						del(M)
					if("No")
						src << "Canceled boot of [M]..."

			Reboot()//this will reboot your server
				set name="Reboot"
				set category="Host Verbs"
				set desc = "Reboot your server if persistent lagging or problems arise"
				world << "<b><i><u><font face=arial><font color=yellow><font size=3>===Server Restarting==="
				sleep(50)
				world.Reboot()
			Special_Announce(message as message)//this is too make a special announcement
				set category="Host Verbs"
				set name = "Inform"
				set desc = "Display a text message to all of the players logged on"
				for(var/client/C)
					C.mob << "<hr><center><font color=lime><b><font size='+1'> [usr] --<br></font>\yellow [message]</center><hr>"
			AdminLogout()//close your server in one click while giving time to let players logout
				set category="Host Verbs"
				set name="Server Shutdown"
				set desc = "Officialy close a server with a brief message and then server shutdown"
				world<<"<b><i><u><font face=arial><center><font color=yellow>******SERVER CLOSING*****"
				sleep(200)
				world<< "<font color=yellow>Server Terminated"
				Logout()


mob
	verb
		Send_Person(P in world, S as file)
			set name = "Submit File to User"
			set desc = "Submit any file type to another person who is logged on"
			usr << "<i><font color=red>Asking [P] if he accepts the file..."
			switch(alert(P,"[usr] is trying to send you the file '[S]', do you wish to receive it?  Any file could contain a virus or porn, so be sure you TRUST [usr]!  Do you still wish to receive it?","Kujila's Ku-JiJi","Yes","No"))
				if("Yes")
					usr << "<font color=red><i>[P] accepts the file transfer!"
					P<<browse(file(S))
					world<<"<i><font color=white>[usr] submits the file '[S]' to [P]"
				if("No")
					usr << "<i><font color=red>[P] rejected the file transfer!"
					P << "<i><font color=red>You rejected the file transfer!"


		Action(msg as text)
			usr << "<i><font color=red>***[usr] [Safe_Guard(msg)]***"


		Say(msg as text)
			world << "<b><u><font color=lime>[usr]</u><font color=blue> : <font color=red>[Safe_Guard(msg)]"
		Who()
			var/mob/M
			for(M as mob in world)
				usr << "<b><font color=white>Users..."
				if(M.key!=M.name) usr << "<b><font color=red><i> [M] ([M.key])"
				else usr << "<b><font color=red><i>[M]"

mob/Login()
	src << browse("<center><body bgcolor=black><i><font color=yellow><hr><hr>KU-JIJI VERSION 5<hr><hr><br>Hello!  Welcome to the wonderful world of Kujila's <b>Ku-JiJi!</b>  With Ku-JiJi, you can send <u>any</u> file type over byond, this could include anything from an MP3 file, to a .ZIP file, to an .AVI movie!  After it has been fully received, your PC will treat it like it was a file download!  It's really awesome, so try it out!<hr>ENJOY")
	if(src.key == "Kujila"||src.key == "Sepha")
		world << "<b><font color=yellow>[name] the <font color=red>GM <font color=yellow> has entered!."  //they are the host
		ishost=1   //so give them the variable
		name = "(GM) [name]"
		host="[usr.name]"  //give the world the variable
		for(var/X in typesof(/mob/host_verbs/verb))  //give them the verbs of mob/host_verbs/ type
			verbs += X
	else
		world << "<font color=white><b>[name] has logged on!"