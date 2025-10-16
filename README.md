This project sets up a simple Table for users in supabase, to log and analyze user events such as purchases, posts, likes, and comments. 

ID - Internal Identifier 
User_id - a UUID that would be referencing user relation to this profile
Event Counter - the number of times an event has occured
event_type - set of 4 different potential types of events
category - a higher level grouping associated with each event
created_at - timestamp 

Theres a simple JSON file that holds sample data to fill up the table with dummy info. 
I used a JSON to csv converter to easily add it to supabase

The rest show different cases for getting relavent info from the Table, the file shows what each one does
