-- Because the way KCD2 MP is made you have to manually import client scripts in the server.toml this goes against my ideal for this framework
-- There is also not a whole lot handled in the client side in KCD2 MP most is done through the server side.
-- As a result I can just simply write a basic translation layer for the client side that the server side can call into and handle the rest of the logic there. This will allow me to keep the client side code to a minimum and not have to worry about importing scripts in the server.toml file.
-- So other devs have access to the client side code from the server side and can call it as needed.
-- This keeps the simplicity that I am trying to create with this framework and allows for a more modular approach to development.

