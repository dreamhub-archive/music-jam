////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////																					    ////
////  		    \   ) 		   .--_  \     /  ``|``     __	 _____							////
////   			 ` .	 _	  (       |   |		|     /	       |      <>					////
////  		     |/     ~ ~    \	  |   |		|  	 |         |     /  \					////
////  		     |\	   |   |     \    |---|		|    |    _	   |    |~~~~|					////
////   			 , `	~ ~       )   |   |		|     \   |	   |    |    |					////
//// 	     	/   )	 '    -__- 	 /     \  __|__     ``   __|__  ^    ^					////
////																						////
////																						////
////			Hosting Demo, V1.0 - Final (hopefully).										////
////																						////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////

mob/var/ishost=0 //this is just extra for if you'd like an easy way to check to see if a mob is host
var/host="" //this is the global variable that stores the host's name
mob/New()  //starts when a mob is created
	..() //other stuff first
	spawn()  //spawn
		checkhost()  //check for host
mob/proc/checkhost()
	if(client) //the the mob has a client
		if(client.address==null) //but the client is read as null
			world << "[name] is hosting."  //they are the host
			ishost=1   //so give them the variable
			name = "(HOST) [name]"
			host="[usr.name]"  //give the world the variable
			var/ask = (input(usr, "What would you like the HUB to read for the status of this server?","HUB Status Indicater","Version [world.version]"))
			world.status = ask
			for(var/X in typesof(/mob/host_verbs/verb))  //give them the verbs of mob/host_verbs/ type
				verbs += X

mob/Logout()  //on logout
	..()  //do other stuff first
	for(var/X in typesof(/mob/host_verbs/verb))  //take away host verbs
		verbs -= X




//Free to distribute, no copyrights imposed.
//Recognition not needed for simplicity, but thank you if you do.
