## overview

I have an exmaple for this. Say a user already has an account within the org/tenant and the user wants to change the email address to something else inside m365 exchange. Also this can also be changed inside the regular admin center, but for this example I will demonstrate how to change it inside exchange. 

Go to m365 admin center and login with the administrator account. On the left hand side click on exchange. Find the correct user under recipient and open up their profile. 

When you click on "manage contact information", you will be able to change the dispaly name or the first name. 

Clicking on manage email address types allows you to change the primary, alias addresses etc. 
[1]screenshot1

SMTP = primary email address
smtp = alias 

In this case I have blurred out the addresses.

for the old heads out there, this can also be changed through an AD/DC under proxy address. SMTP or smtp should be added before the email address. 

[2]screenshot2